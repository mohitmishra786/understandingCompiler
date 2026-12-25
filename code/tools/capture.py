"""Run the programs of the book and keep their output.

Usage: python3 tools/capture.py [--check] [--only DIR]

Each [[program]] in examples.toml names a directory, the commands to run
there, and a file for the output in the results/ folder of its chapter. Run
it in the pinned compiler image. --check fails when an output differs from
the file. `machines` limits a program whose output depends on the processor
family. `mask` lists patterns that change from run to run, such as stack
addresses, and the text to print in their place. `hide` drops lines. With
`plain` the file has only the output, without the commands. A program with
image = "jit" runs in the image of jit.Dockerfile. Programs run in a copy of
their directory. With `reads_code` the variable CODE has the path of code/.
"""
import argparse
import concurrent.futures as futures
import difflib
import os
import pathlib
import platform
import re
import shutil
import subprocess
import sys
import tempfile

import table as examples

CODE = examples.CODE
WIDTH = 72


def wrap(line, end=""):
    """Break a line that is too long for the page. The rest is indented."""
    out = []
    while len(line) > WIDTH and " " in line[8:WIDTH - len(end)]:
        cut = line.rindex(" ", 8, WIDTH - len(end))
        out.append(line[:cut] + end)
        line = "    " + line[cut + 1:]
    return out + [line]


def run(p):
    out, problems = [], []
    with tempfile.TemporaryDirectory() as tmp:
        work = pathlib.Path(tmp, "work")
        shutil.copytree(CODE / p["dir"], work)
        shutil.copytree(CODE / "common", pathlib.Path(tmp, "common"))
        for command in p["commands"]:
            silent = command.startswith("@")  # preparation that the reader need not see
            try:
                r = subprocess.run(command.lstrip("@"), shell=True, cwd=work, stdout=subprocess.PIPE,
                                   stderr=subprocess.STDOUT, text=True, errors="replace", timeout=600,
                                   env={**os.environ, "LC_ALL": "C.UTF-8", "COLUMNS": "72", "GO111MODULE": "off",
                                        **({"CODE": str(CODE)} if p.get("reads_code") else {})})
            except subprocess.TimeoutExpired:
                problems.append(f"{command}: no result after 600 s")
                break
            if r.returncode not in (0, *p.get("exit", [])):
                problems.append(f"{command}: exit {r.returncode}\n{r.stdout}")
            if silent:
                continue
            if not p.get("plain"):
                out += wrap(f"$ {command}", " \\")
            text = r.stdout.expandtabs(8).replace(str(work) + "/", "").replace(str(work), ".")
            for pattern, shown in p.get("mask", []):
                text = re.sub(pattern, shown, text)
            for line in text.splitlines():
                if not any(re.search(h, line) for h in p.get("hide", [])):
                    out += wrap(line.rstrip()) if p.get("wrap", not p.get("plain")) else [line.rstrip()]
    return "\n".join(out) + "\n", problems


ap = argparse.ArgumentParser()
ap.add_argument("--check", action="store_true")
ap.add_argument("--only", default="")
args = ap.parse_args()
programs = [p for p in examples.load().get("program", []) if platform.machine() in p.get("machines", ["x86_64"])
            and p["dir"].startswith(args.only) and examples.here(p)]
bad = 0
with futures.ThreadPoolExecutor(os.cpu_count()) as pool:
    for p, (text, problems) in zip(programs, pool.map(run, programs)):
        path = CODE / p["dir"].split("/")[0] / "results" / p["output"]
        bad += len(problems)
        print("".join(f"{path.relative_to(CODE)}: {x}\n" for x in problems), end="")
        old = path.read_text() if path.exists() else ""
        if not args.check:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
        elif old != text:
            bad += 1
            sys.stdout.writelines(difflib.unified_diff(old.splitlines(True), text.splitlines(True),
                                                       str(path.relative_to(CODE)), "new run"))
print(f"{len(programs)} programs, {bad} problems")
sys.exit(bool(bad))
