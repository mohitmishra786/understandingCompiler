"""Generate every assembly listing of the book.

Usage: python3 tools/gen_asm.py [--check] [--only DIR] [--loose]

Run it inside the pinned compiler image (see `make listings`). The machine
decides the target: the amd64 image writes the x86-64 files, the arm64 image
the Arm64 files, and a Windows machine the files made by MSVC. --check
compares with the committed files and fails on any difference. --loose only
reports differences, for compilers that are not pinned. All modes test the
property that a listing is meant to show, and that every note in
examples.toml still finds its line.
"""
import argparse
import concurrent.futures as futures
import difflib
import os
import pathlib
import platform
import re
import shlex
import subprocess
import sys
import tempfile

import table as examples

HOST = {"x86_64": "x86-64", "aarch64": "arm64", "AMD64": "msvc"}[platform.machine()]
MARCH = {"x86-64": "", "x86-64-v3": "x86-64-v3", "x86-64-v4": "x86-64-v4", "arm64": "", "arm64-lse": "armv8.1-a",
         "arm64-sve2": "armv9-a", "x86-64-windows": ""}
CPU = {"x86-64-v3": "x86-64-v3", "x86-64-v4": "x86-64-v4", "arm64-lse": "neoverse-n1", "arm64-sve2": "neoverse-n2"}
ZIG_CPU = {k: v.replace("-", "_") for k, v in CPU.items()}
WIDTH, NOTE = 72, 34


def sh(cmd, cwd, env=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, env={**os.environ, **(env or {})})
    if p.returncode:
        raise RuntimeError(f"{shlex.join(map(str, cmd))}\n{p.stdout}{p.stderr}")
    return p.stdout, p.stderr


def version(tool):
    command = {"gcc": ["gcc", "-dumpfullversion"], "clang": ["clang", "--version"], "rustc": ["rustc", "--version"],
               "go": ["go", "version"], "zig": ["zig", "version"], "msvc": ["cl"]}[tool]
    p = subprocess.run(command, capture_output=True, text=True)
    number = re.search(r"\d+\.\d+(\.\d+)?", p.stdout + p.stderr)[0]
    return {"gcc": "GCC", "clang": "Clang", "rustc": "rustc", "go": "Go", "zig": "Zig", "msvc": "MSVC"}[tool] + " " + number


def command(tool, lang, target, flags, source):
    """The command as the reader would type it, without output options."""
    x86 = target.startswith("x86")
    if tool == "msvc":
        return ["cl", "/c", "/std:c17" if lang == "c" else "/std:c++20", *flags, "/FA", source]
    if tool in ("gcc", "clang"):
        name = {"c": tool, "c++": {"gcc": "g++", "clang": "clang++"}[tool]}[lang]
        standard = [] if any(f.startswith("-std=") for f in flags) else ["-std=c17" if lang == "c" else "-std=c++20"]
        cmd = [name, *standard, *flags]
        if target == "x86-64-windows":
            cmd.append("--target=x86_64-pc-windows-msvc")
        if MARCH[target]:
            cmd.append("-march=" + MARCH[target])
        return cmd + ["-S"] + (["-masm=intel"] if x86 else []) + [source]
    if tool == "rustc":
        cmd = ["rustc", "--crate-type=lib", "--emit=asm", *flags]
        if target in CPU:
            cmd += ["-C", "target-cpu=" + CPU[target]]
        return cmd + (["-C", "llvm-args=-x86-asm-syntax=intel"] if x86 else []) + [source]
    if tool == "zig":
        cmd = ["zig", "build-obj", *flags]
        if target in ZIG_CPU:
            cmd.append("-mcpu=" + ZIG_CPU[target])
        else:
            cmd.append("-mcpu=baseline")
        return cmd + [source]
    return ["go", "build", *flags, source]


def shorten(line):
    """Replace a mangled Rust name by its last part, and drop hash values."""
    def last(m):
        path, names = re.sub(r"Cs[0-9A-Za-z]+_", "C", m[0]), []
        while found := re.search(r"(\d+)_?", path):
            end = found.end() + int(found[1])
            names.append(path[found.end():end].lstrip("_"))
            path = path[end:]
        return names[-1] if names else m[0]
    line = re.sub(r"(\.Lanon)\.[0-9a-f]{32}", r"\1", line)
    return re.sub(r"\b_R[A-Z]\w+", last, line)


def row(op, args=""):
    args = args.replace("\t", " ")  # as in "lock cmpxchg"
    return f"    {op:<7} {re.sub(r',(?=\S)', ', ', args)}".rstrip()


def cut_function(asm, name, symbol=None):
    """The instructions of one function, with the constants it refers to.

    GCC 16 prints symbol names in quotes in Intel syntax. They are removed.
    When two functions are identical a compiler may emit one of them and make
    the other name an alias. The alias is then the first line. `symbol` is a
    pattern for a name that contains a hash value."""
    lines = re.sub(r'(?m)^((?!\s*\.(?:ascii|string|asciz)).*)$',
                   lambda m: re.sub(r'"([\w.$]+)"', r"\1", m[1]), asm).splitlines()
    start = next((i for i, s in enumerate(lines) if re.match(rf'"?{symbol or re.escape(name)}"?:', s)), None)
    if start is None:
        alias = re.search(rf"^\s*(?:\.set\s+)?{re.escape(name)}\s*[,=]\s*([\w.$]+)\s*$", "\n".join(lines), re.M)
        if alias and alias[1] != name:
            return [row(".set", f"{name}, {alias[1]}"), *cut_function(asm, alias[1])]
        raise RuntimeError(f"function {name} is not in the output")
    if symbol:
        lines[start] = name + ":"
    body = []
    for s in lines[start:]:
        if re.match(r"\s*\.(size|cfi_endproc|seh_endproc|def|globl)\b", s):
            break
        s = re.sub(r"\s+(#|//|@)\s.*$", "", s).rstrip()
        if not s.strip() or (re.match(r"\s*(\.(?!L)[\w.]+|#.*|//.*)(\s|$)", s)
                             and not re.match(r"\s*\.(long|quad|word|xword|byte|hword)\s+\(?\.L(?!tmp)", s)):
            continue  # a table of addresses stays, other directives go
        body.append(s)

    def labels(rows):
        return set(re.findall(r"\.L[\w.$]+", "\n".join(s for s in rows if not s.endswith(":"))))

    used = labels(body)
    tables = {}
    for label in sorted(used):
        at = next((i for i, s in enumerate(lines) if s.startswith(label + ":")), None)
        if at is None or any(s.startswith(label + ":") for s in body):
            continue
        rows = []
        for s in lines[at + 1:at + 33]:
            m = re.match(r"\s*\.(long|quad|word|xword|byte|zero|short|2byte|4byte|8byte)\s+([^#/]*)", s)
            if not m:
                break
            rows.append(row("." + m[1], m[2].strip()))
        if rows:
            tables[label] = rows
        used |= labels(rows)
    body = [s for s in body if not (s.startswith(".L") and s.endswith(":") and s[:-1] not in used)]
    out = []
    for s in body:
        m = re.match(r"\s+(\S+)\s*(.*)$", s)
        out.append(row(m[1], m[2]) if m else s)
    for label, rows in tables.items():
        out += [label + ":", *rows]
    return [shorten(s) for s in out]


def cut_msvc(asm, name):
    """One function from a listing of MSVC. The names that it gives to stack
    slots are replaced by their offsets."""
    m = re.search(rf"^{re.escape(name)}\s+PROC[^\n]*\n(.*?)^{re.escape(name)}\s+ENDP", asm, re.M | re.S)
    if not m:
        raise RuntimeError(f"function {name} is not in the output")
    before = asm[:m.start()].rsplit("SEGMENT", 1)[-1]
    slots = dict(re.findall(r"^(\S+\$\S*) = (-?\d+)", before, re.M))
    out = [name + ":"]
    for s in m[1].splitlines():
        s = re.sub(r"\s*;.*$", "", s).rstrip()
        if not s or re.match(r"\s+npad\b", s):
            continue
        s = re.sub(r"(\S*\$\S*?)\[(\w+)\]", lambda k: f"[{k[2]}{int(slots[k[1]]):+d}]" if k[1] in slots else k[0], s)
        s = re.sub(r"\$(LL?N?\d+)@\w+", r"\1", s)
        found = re.match(r"\s+(\S+)\s*(.*)$", s)
        out.append(row(found[1], found[2]) if found else s)
    text = "\n".join(s for s in out if not s.endswith(":"))
    return [out[0], *(s for s in out[1:] if not s.endswith(":") or s[:-1] in text)]


def cut_dump(dump, name):
    """Turn a disassembly by objdump into a labelled listing. Calls and
    constants get the names that the relocations hold, and small numbers are
    written in decimal, as the compilers print them."""
    rows = []
    for addr, op, args in re.findall(r"^[ \t]*([0-9a-f]+):[ \t]+(\S+)[ \t]*(.*?)[ \t]*$", dump, re.M):
        if not op.startswith("R_"):
            rows.append([addr, op, args])
            continue
        symbol = re.sub(r"[-+]0x[0-9a-f]+$", "", args)
        symbol = symbol if symbol.startswith(".") else symbol.split(".")[-1]
        before = rows[-1]
        if "[rip" in before[2]:
            before[2] = re.sub(r"\[rip\+0x[0-9a-f]+\].*", f"[rip+{symbol}]", before[2])
        elif before[1] in ("call", "jmp", "bl", "b"):
            before[2] = symbol
        elif before[1] == "adrp":
            before[2] = re.sub(r",.*", f", {symbol}", before[2])
        elif op.endswith("LO12_NC"):
            before[2] = re.sub(r"#0x0|(?<=\w)\]", lambda m: f":lo12:{symbol}" if m[0] != "]" else f", :lo12:{symbol}]", before[2])
    if not rows:
        raise RuntimeError(f"function {name} is not in the binary")
    while rows and rows[-1][1] in ("int3", "nop", "udf", ".word", "xchg", "cs", "data16"):
        rows.pop()
    addresses = {r[0] for r in rows}
    found = [re.search(r"\b(?:0x)?([0-9a-f]+) <", r[2]) for r in rows]
    targets = {m[1] for m in found if m and m[1] in addresses}
    labels = {t: f".L{i}" for i, t in enumerate(sorted(targets, key=lambda t: int(t, 16)), 1)}
    out = [f"{name}:"]
    for addr, op, args in rows:
        if addr in labels:
            out.append(labels[addr] + ":")
        constant = re.search(r"[ \t]+# [0-9a-f]+ <([^>+]+)(?:\+0x[0-9a-f]+)?>$", args)
        if constant:  # name the constant, its distance changes with every build
            args = re.sub(r"\[rip\+0x[0-9a-f]+\]", lambda _: f"[rip+{constant[1]}]", args[:constant.start()])
        args = re.sub(r"[ \t]+//.*$", "", args)
        m = re.search(r"\b(?:0x)?([0-9a-f]+) <([^>+]+)(\+0x[0-9a-f]+)?>", args)
        if m:
            args = args[:m.start()] + (labels.get(m[1]) or m[2])
        args = re.sub(r"0x((?:f{8})?f{4}[0-9a-f]{4})\b", lambda m: str(int(m[1], 16) - (1 << 4 * len(m[1]))), args)
        args = re.sub(r"\*1(?=[]+-])", "", args)  # objdump writes a factor of 1
        args = re.sub(r"0x([0-9a-f]{1,4})\b", lambda m: str(int(m[1], 16)), args)
        out.append(row(op, args))
    return out


def wrap(cmd, mark):
    lines, line = [], mark
    words = []
    for word in cmd:  # an option and its value stay together
        if words and words[-1] in ("-C", "-O"):
            words[-1] += " " + word
        else:
            words.append(word)
    for word in words:
        if len(line) + 1 + len(word) > WIDTH - 2:
            lines.append(line + " \\")
            line = mark + "  "
        line += " " + word
    return lines + [line]


def annotate(body, notes, mark):
    """Write the notes behind their lines. Each pattern finds the first line
    after the line of the note before it."""
    at = 0
    for pattern, text in notes:
        found = next((i for i in range(at, len(body)) if re.search(pattern, body[i])), None)
        if found is None:
            raise RuntimeError(f"no line for the note {pattern!r}: {text}")
        line = body[found].ljust(NOTE - 2) + f"  {mark} {text}"
        if len(line) > WIDTH:
            raise RuntimeError(f"note is {len(line) - WIDTH} characters too long: {line.strip()}")
        body[found], at = line, found + 1
    return body


def assembly(job, base, cmd, tmp):
    tool, target, name = job["tool"], job["target"], job["item"]["function"]
    x86 = target.startswith("x86")
    if tool == "msvc":
        out = os.path.join(tmp, "out.asm")
        sh([*cmd[:-2], "/FA", "/Fa" + out, "/Fo" + os.path.join(tmp, "out.obj"), "/nologo", cmd[-1]], base)
        return cut_msvc(pathlib.Path(out).read_text(encoding="utf-8", errors="replace"), name)
    if tool in ("go", "zig"):  # Zig prints assembly in AT&T syntax only
        exe = os.path.join(tmp, "prog")
        if tool == "go":
            env = {"GOAMD64": "v3"} if target == "x86-64-v3" else {}
            sh([*cmd[:-1], "-o", exe, cmd[-1]], base, {**env, "GOCACHE": os.path.join(tmp, "cache"), "GO111MODULE": "off"})
            symbol = "main." + name
        else:
            sh([*cmd, "-femit-bin=" + exe, "--cache-dir", tmp], base)
            symbol = name
        style = ["-M", "intel"] if x86 else []
        more = ["-r"] if tool == "zig" else []
        return cut_dump(sh(["objdump", "-d", *more, *style, "--no-show-raw-insn", f"--disassemble={symbol}", exe], base)[0], name)
    asm = os.path.join(tmp, "out.s")
    quiet = ["-fno-asynchronous-unwind-tables"] if tool in ("gcc", "clang") else []
    sh([*cmd, *quiet, "-o", asm], base)
    return cut_function(pathlib.Path(asm).read_text(), name, job["item"].get("symbol"))


def build(job, base):
    tool, target, item = job["tool"], job["target"], job["item"]
    cmd = command(tool, examples.LANGUAGE[pathlib.Path(item["source"]).suffix], target, job["flags"], item["source"])
    mark = ";" if tool == "msvc" else "#" if target.startswith("x86") else "//"
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as tmp:
        body = assembly(job, base, cmd, tmp)
    if tool == "go" and target == "x86-64-v3":
        cmd = ["GOAMD64=v3"] + cmd
    problems = list(expected(job, body))
    try:
        body = annotate(body, job["notes"], mark)
    except RuntimeError as e:
        problems.append(str(e))
    return [f"{mark} {version(tool)}, {target}", *wrap(cmd, mark)] + body, problems


def expected(job, body):
    """Check the property the example exists to show."""
    code = "\n".join(body)
    tags = {job["tool"], job["target"], job["target"].split("-v")[0]}
    for rule in job["item"].get("expect", []):
        if set(rule.get("only", [])) <= tags:
            for p in rule.get("has", []):
                if not re.search(p, code):
                    yield f"expected {p!r}, not found"
            for p in rule.get("hasnt", []):
                if re.search(p, code):
                    yield f"expected no {p!r}, found it"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--loose", action="store_true")
    ap.add_argument("--only", default="")
    args = ap.parse_args()
    jobs = []
    table = examples.load()
    for ex in table["example"] + table.get("exercise", []):
        if not ex["dir"].startswith(args.only):
            continue
        base = examples.CODE / ex.get("solution", ex["dir"])
        out = examples.CODE / ex["dir"] / ("" if "solution" in ex else "listings")
        for item in ex["listing"]:
            for tool in item["compilers"]:
                for target in item["targets"]:
                    if (tool == "msvc") if HOST == "msvc" else (tool != "msvc" and target.startswith(HOST)):
                        jobs.append({"item": item, "tool": tool, "target": target, "base": base, "out": out,
                                     "flags": shlex.split(examples.flags(item, tool)),
                                     "notes": ex.get("notes", {}).get(f"{item['name']}.{target}.{tool}", [])})
    bad = changed = 0
    with futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        results = [pool.submit(build, j, j["base"]) for j in jobs]
        for job, result in zip(jobs, results):
            path = job["out"] / f"{job['item']['name']}.{job['target']}.{job['tool']}.s"
            try:
                body, problems = result.result()
            except RuntimeError as e:
                print(f"FAIL {path}: {e}")
                bad += 1
                continue
            for problem in problems:
                print(f"PROPERTY {path}: {problem}")
                bad += 1
            text = "\n".join(body) + "\n"
            old = path.read_text(encoding="utf-8") if path.exists() else ""
            if old == text:
                continue
            changed += 1
            if args.loose and not old:
                print(f"MISSING {path}")
                bad += 1
            if args.check or args.loose:
                sys.stdout.writelines(difflib.unified_diff(
                    old.splitlines(True), text.splitlines(True), str(path), "regenerated"))
            else:
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(text, encoding="utf-8", newline="\n")
    print(f"{HOST}: {len(jobs)} listings, {changed} changed, {bad} problems")
    sys.exit(bool(bad or (args.check and changed)))


main()
