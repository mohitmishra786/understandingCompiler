"""Compiler Explorer links for the examples and the exercises.

Usage: python3 tools/explorer.py           open every link that changed
       python3 tools/explorer.py --all     open every link

A long link holds the source, the compilers and the flags, and stores nothing
on the server. gen_index.py writes these links into INDEX.md and the READMEs.
This script compiles every pane through the service, one example at a time in
three threads. Then it asks the service for a short link, which can be
printed. explorer.json keeps the short links, so that unchanged examples are
not sent again.
"""
import base64
import concurrent.futures as futures
import hashlib
import json
import pathlib
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zlib

import table as examples

CODE = examples.CODE
CACHE = CODE / "explorer.json"
SITE = "https://godbolt.org"
# Identifiers of the compilers that the listings use, for x86-64.
IDS = {(".c", "gcc"): "cg162", (".c", "clang"): "cclang2318", (".cc", "gcc"): "g162", (".cc", "clang"): "clang2318",
       (".rs", "rustc"): "r11000", (".go", "go"): "gl1260", (".zig", "zig"): "z0171",
       (".cs", "dotnet"): "dotnet110csharpcoreclr"}


def whole(path):
    """The lines of a file, with the text of its own headers in place."""
    for line in path.read_text().splitlines():
        own = re.match(r'#include "(.+)"', line)
        if own:
            header = path.parent / own[1]
            yield from whole(header if header.exists() else CODE / "common" / own[1])
        else:
            yield line


def panes(example):
    """The source text and the compiler panes, one session for each source."""
    sessions = {}
    for pane in example["explorer"]:
        source, compiler, flags = pane
        path = CODE / example["dir"] / source
        kept = [s for s in whole(path) if "ANCHOR" not in s]
        text = re.sub(r"\n{3,}", "\n\n", "\n".join(kept)).strip() + "\n"
        session = sessions.setdefault(source, {"id": len(sessions) + 1, "language": examples.LANGUAGE[path.suffix],
                                               "source": text, "compilers": []})
        standard = {".c": " -std=c17", ".cc": " -std=c++20"}.get(path.suffix, "") if "-std=" not in flags else ""
        session["compilers"].append({"id": IDS[path.suffix, compiler], "options": flags + standard})
    return {"sessions": list(sessions.values())}


def link(example):
    packed = zlib.compress(json.dumps(panes(example), separators=(",", ":")).encode(), 9)
    return f"{SITE}/clientstate/{urllib.parse.quote(base64.b64encode(packed).decode(), safe='')}"


def digest(example):
    return hashlib.sha256(json.dumps(panes(example)).encode()).hexdigest()[:16]


def fetch(url, body=None):
    headers = {"Accept": "application/json", "User-Agent": "book-link-check"}
    if body is not None:
        headers["Content-Type"] = "application/json"
        body = json.dumps(body).encode()
    for wait in (30, 60, 120, 240, 0):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, body, headers), timeout=60) as r:
                return r.status, r.read().decode()
        except urllib.error.HTTPError as e:
            # Too many requests: wait as long as the service asks for.
            if e.code != 429 or not wait:
                raise
            asked = e.headers.get("Retry-After", "")
            time.sleep(max(wait, int(asked) if asked.isdigit() else 0))


def shorten(example):
    """The same address for the same content, however often one asks."""
    short = json.loads(fetch(f"{SITE}/api/shortener", panes(example))[1])["url"]
    if not re.fullmatch(rf"{SITE}/z/\w+", short):
        raise ValueError(f"{short} is not a short link")
    return short


def check(example):
    """Open the page, then compile each pane the way the page does."""
    problems = []
    try:
        status, _ = fetch(link(example))
        if status != 200:
            problems.append(f"page answered {status}")
        for session in panes(example)["sessions"]:
            for c in session["compilers"]:
                body = {"source": session["source"], "lang": session["language"], "allowStoreCodeDebug": False,
                        "options": {"userArguments": c["options"], "filters": {"intel": True, "directives": True}}}
                result = json.loads(fetch(f"{SITE}/api/compiler/{c['id']}/compile", body)[1])
                refused = result.get("code") != 0
                if example.get("refused"):  # the example shows an error message
                    if not refused:
                        problems.append(f"{c['id']} {c['options']}: accepted")
                elif refused or len(result.get("asm", [])) < 2:
                    why = " ".join(x["text"] for x in result.get("stderr", []))[:300]
                    problems.append(f"{c['id']} {c['options']}: exit {result.get('code')} {why}")
    except (urllib.error.URLError, TimeoutError) as e:
        problems.append(str(e))
    return problems


def main():
    linked = examples.linked(examples.load())
    cache = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    now = {e["id"]: digest(e) for e in linked}
    todo = [e for e in linked if "--all" in sys.argv or cache.get(e["id"], {}).get("content") != now[e["id"]]]
    bad = 0

    def visit(example):
        problems, short = check(example), None
        if not problems:
            try:
                short = shorten(example)
            except (urllib.error.URLError, TimeoutError, ValueError, KeyError) as e:
                problems.append(f"no short link: {e}")
        return problems, short

    with futures.ThreadPoolExecutor(3) as pool:
        for e, (result, short) in zip(todo, pool.map(visit, todo)):
            print(f"{e['id']}: {'; '.join(result) or f'opens and compiles, {short}'}", flush=True)
            bad += bool(result)
            if not result:
                cache[e["id"]] = {"content": now[e["id"]], "short": short}
    cache = {k: v for k, v in sorted(cache.items()) if k in now}
    CACHE.write_text(json.dumps(cache, indent=1) + "\n")
    print(f"checked {len(todo)} of {len(linked)} links, {bad} problems")
    sys.exit(bool(bad))


if __name__ == "__main__":
    main()
