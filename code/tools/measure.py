"""Run the measurements of the book on this machine.

Usage: python3 tools/measure.py OUT [chapter ...]

Each [[measure]] in examples.toml names a directory, the commands to run
there and a file for the result. OUT/chNN/results/<machine>/<file> gets what
is needed to repeat the run, the commands, and what they printed. An entry
may list `machines`, for a measurement that makes sense on one processor
family only. An entry with image = "jit" runs in the image of
jit.Dockerfile. Set CPU_NAME where /proc/cpuinfo does not name the processor.
"""
import datetime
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
TOOLS = {"gcc": ("GCC", ["gcc", "-dumpfullversion"]), "g++": ("GCC", ["gcc", "-dumpfullversion"]),
         "clang": ("Clang", ["clang", "--version"]), "clang++": ("Clang", ["clang", "--version"]),
         "rustc": ("rustc", ["rustc", "--version"]), "go": ("Go", ["go", "version"]),
         "zig": ("Zig", ["zig", "version"]), "dotnet": (".NET SDK", ["dotnet", "--version"]),
         "java": ("Java", ["java", "-version"]), "node": ("Node.js", ["node", "--version"])}
CPU = os.environ.get("CPU_NAME", "").strip() or "unknown"


def machine():
    """A short name for the processor, for example epyc-7763."""
    name = re.sub(r"\(R\)|\(TM\)|\bCPU\b|@.*|\d+-Core|Processor|Platinum|AMD|Intel", " ", CPU)
    return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")


def compilers(commands, base):
    """The versions of all compilers that the commands and their scripts run."""
    names, text = {}, " ".join(commands)
    for script in re.findall(r"\S+\.sh\b", text):
        text += "".join(f.read_text() for f in [base / script, *base.glob("*/" + script)] if f.exists())
    for word in re.findall(r"[\w+]+", text):
        if word in TOOLS and shutil.which(word):
            label, command = TOOLS[word]
            told = subprocess.run(command, text=True, check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            names[label] = re.search(r"\d+\.\d+(\.\d+)*", told.stdout)[0]
    return ", ".join(f"{k} {v}" for k, v in names.items()) or "none"


def header(commands, base):
    return "\n".join([
        f"CPU:      {CPU}, {os.cpu_count()} CPUs",
        f"System:   {platform.system()} {platform.release()}, {platform.machine()}",
        f"Compiler: {compilers(commands, base)}",
        f"Commit:   {os.environ.get('GITHUB_SHA', 'unknown')}",
        f"Date:     {datetime.datetime.now(datetime.UTC):%Y-%m-%d}", ""])


out, chapters = pathlib.Path(sys.argv[1]).resolve(), {f"ch{int(a):02d}" for a in sys.argv[2:]}
bad = 0
for m in examples.load().get("measure", []):
    chapter = m["dir"].split("/")[0]
    if chapters and chapter not in chapters or platform.machine() not in m.get("machines", [platform.machine()]):
        continue
    if not examples.here(m):
        continue
    lines = [header(m["commands"], CODE / m["dir"])]
    with tempfile.TemporaryDirectory() as tmp:
        work = pathlib.Path(tmp, "work")
        shutil.copytree(CODE / m["dir"], work)
        shutil.copytree(CODE / "common", pathlib.Path(tmp, "common"))
        for command in m["commands"]:
            r = subprocess.run(command, shell=True, cwd=work, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               text=True, errors="replace", timeout=900, env={**os.environ, "GO111MODULE": "off"})
            lines += [f"$ {command}", *(line.rstrip() for line in r.stdout.rstrip("\n").split("\n"))] if r.stdout else [f"$ {command}"]
            if r.returncode:
                bad += 1
                lines.append(f"exit {r.returncode}")
                break
    text = "\n".join(lines) + "\n"
    path = out / chapter / "results" / machine() / m["output"]
    print(f"== {path.relative_to(out)}\n{text}", flush=True)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)
sys.exit(bool(bad))
