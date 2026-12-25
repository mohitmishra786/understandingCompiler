"""Test the examples that have a listing made by MSVC.

Usage: python3 tools/run_msvc.py      in a Windows shell where `cl` works

Each source is built twice, with the flags of its listing and with /Od under
the names ref_<function>. test/test.c calls both and compares. Parts of a
test that need another language are inside #ifndef _MSC_VER.
"""
import pathlib
import shlex
import subprocess
import sys
import tempfile

import table as examples

bad = count = 0
for ex in examples.load()["example"]:
    items = [i for i in ex["listing"] if "msvc" in i["compilers"]]
    if not items:
        continue
    here = examples.CODE / ex["dir"]
    count += 1
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as tmp:
        work = pathlib.Path(tmp)
        test = next(here.glob("test/test.c*"))
        steps, objects = [["/I", examples.CODE / "common", f"/Fo{work / 'test.obj'}", test]], [work / "test.obj"]
        for source in {i["source"]: i for i in items}.values():
            path = here / source["source"]
            names = sorted({f"/D{i['function']}=ref_{i['function']}" for i in items if i["source"] == source["source"]}
                           | {f"/D{f}=ref_{f}" for f in ex.get("msvc_rename", [])})
            tested, plain = work / (path.stem + ".obj"), work / ("ref_" + path.stem + ".obj")
            steps += [[*shlex.split(examples.flags(source, "msvc")), f"/Fo{tested}", path], ["/Od", *names, f"/Fo{plain}", path]]
            objects += [tested, plain]
        commands = [["cl", "/nologo", "/c", "/W3", "/std:c17" if s[-1].suffix == ".c" else "/std:c++20", *s] for s in steps]
        commands += [["cl", "/nologo", f"/Fe{work / 'test.exe'}", *objects], [work / "test.exe"]]
        for command in commands:
            p = subprocess.run([str(c) for c in command], capture_output=True, text=True, timeout=300, cwd=work)
            if p.returncode:
                bad += 1
                print(f"FAIL  {ex['dir']}\n{' '.join(map(str, command))}\n{p.stdout}{p.stderr}")
                break
        else:
            print(f"pass  {ex['dir']}  {p.stdout.strip()}")
print(f"{count} examples with MSVC, {bad} failed")
sys.exit(bool(bad))
