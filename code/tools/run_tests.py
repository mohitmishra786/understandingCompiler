"""Test the examples and exercises of one chapter.

Usage: python3 tools/run_tests.py 04               test every example
       python3 tools/run_tests.py all              the same for all chapters
       python3 tools/run_tests.py 04 --only div    test the examples with this word in their path
       python3 tools/run_tests.py 04 --exercise 2  test your answer
       python3 tools/run_tests.py 04 --exercises   starters fail, solutions pass

An example is built from its sources in c/, cpp/, rust/ and zig/. C and C++
sources are built twice: with the flags under test, and at -O0 with every
function renamed to ref_<name>. test/test.c calls both and compares. Go
sources carry their own test in main. Uses the compilers it finds: gcc,
clang, rustc, go, zig. An example with image = "jit" is tested in the image
of jit.Dockerfile, and the others in compilers.Dockerfile.
"""
import argparse
import concurrent.futures as futures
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
STRICT = ["-Wall", "-Wextra", "-Werror"]
WARN = ["-std=c17", "-D_POSIX_C_SOURCE=200809L", *STRICT]
CPP = {"gcc": "g++", "clang": "clang++"}
SANITIZE = ["-O1", "-g", "-fsanitize=address,undefined", "-fno-sanitize-recover=all"]
MODES = {"-O0": ["-O0"], "-O2": ["-O2"], "-O3": ["-O3"], "sanitizers": SANITIZE}
X86 = platform.machine() in ("x86_64", "AMD64")
if X86:
    MODES["-O2 -march=x86-64-v3"] = ["-O2", "-march=x86-64-v3"]
ZIG_MODE = {"-O0": "Debug", "-O2": "ReleaseFast", "-O3": "ReleaseSmall"}
COMPILE, RUN = 600, 120  # seconds


class Failed(Exception):
    pass


def sh(cmd, limit=RUN):
    env = {**os.environ, "GO111MODULE": "off"}
    try:
        p = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, timeout=limit, env=env)
    except subprocess.TimeoutExpired:
        raise Failed(f"{' '.join(map(str, cmd))}: no result after {limit} s") from None
    if p.returncode:
        raise Failed(f"{' '.join(map(str, cmd))}\n{p.stdout}{p.stderr}".rstrip())
    return p.stdout


def functions(obj):
    """Names of the functions that an object file defines."""
    under = "_" if platform.system() == "Darwin" else ""
    names = re.findall(rf" T {under}(\w+)$", sh(["nm", obj]), re.M)
    return [n for n in names if not n.startswith("_Z")]  # C++ names stay


def rust_library(source, tmp, edition):
    lib = tmp / f"lib{source.stem}_rs.a"
    sh(["rustc", "--edition", edition, "-D", "warnings", "-O", "--crate-type=staticlib", "-C", "panic=abort", "-o", lib, source], COMPILE)
    return lib


def zig_object(source, tmp, mode):
    obj = tmp / f"{source.stem}_zig.o"
    sh(["zig", "build-obj", "-O", mode, "-mcpu=baseline", "-fPIC", "-fcompiler-rt", "-lc", f"-femit-bin={obj}",
        "--cache-dir", tmp / "zig", source], COMPILE)
    return obj


def test_c(example, cc, label, more=(), plain_too=True, edition="2015"):
    """Build the sources with one compiler and one set of flags, and run the test."""
    flags = MODES[label]
    with tempfile.TemporaryDirectory() as name:
        tmp, objects = pathlib.Path(name), []
        cpp = sorted(example.glob("cpp/*.cc"))
        for source in sorted(example.glob("c/*.c")) + cpp:
            build = [CPP[cc], "-std=c++20", *STRICT] if source in cpp else [cc, *WARN]
            build += more
            tested, plain = tmp / f"{source.name}.o", tmp / f"ref_{source.name}.o"
            sh([*build, *flags, "-c", source, "-o", tested], COMPILE)
            objects.append(tested)
            if plain_too:
                renames = [f"-D{f}=ref_{f}" for f in functions(tested)]
                sh([*build, "-O0", *renames, "-c", source, "-o", plain], COMPILE)
                objects.append(plain)
        rust, zig = sorted(example.glob("rust/*.rs")), sorted(example.glob("zig/*.zig"))
        for sources, tool in ((rust, "rustc"), (zig, "zig")):
            if sources and not shutil.which(tool):
                return f"skipped, {tool} not found"
        objects += [rust_library(r, tmp, edition) for r in rust]
        objects += [zig_object(z, tmp, ZIG_MODE.get(label, "ReleaseSafe")) for z in zig]
        exe, main = tmp / "test", tmp / "main.o"
        extra = ["-lm", "-lpthread"] + (["-ldl"] if rust else [])
        sh([cc, *WARN, *flags, "-I", CODE / "common", "-c", example / "test/test.c", "-o", main])
        sh([CPP[cc] if cpp else cc, *flags, *more, main, *objects, "-o", exe, *extra])
        return sh([exe]).strip()


def test_go(source):
    sh(["go", "vet", source], COMPILE)
    return sh(["go", "run", source], COMPILE).strip().splitlines()[-1]


def compilers(wanted=None):
    found = [c for c in wanted or ("gcc", "clang") if shutil.which(c)]
    return found or sys.exit("no C compiler found")


def test_examples(chapter, only):
    jobs = {}
    with futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        for ex in examples.load()["example"]:
            if not ex["id"].startswith(chapter) or only not in ex["dir"] or not examples.here(ex):
                continue
            here = CODE / ex["dir"]
            if platform.machine() not in ex.get("machines", [platform.machine()]):
                continue
            if "check" in ex:  # an example with a script of its own
                jobs[f"{ex['dir']}: {ex['check']}"] = pool.submit(sh, ["sh", here / ex["check"]], COMPILE)
                continue
            if (here / "test/test.c").is_file():
                for cc in compilers(ex.get("test_compilers")):
                    for label in ex.get("test_modes", MODES):
                        if label in MODES:
                            jobs[f"{ex['dir']}: {cc} {label}"] = pool.submit(
                                test_c, here, cc, label, ex.get("test_flags", []), ex.get("reference", True),
                                ex.get("edition", "2015"))
            for source in here.glob("go/*.go"):
                if shutil.which("go"):
                    jobs[f"{ex['dir']}: go"] = pool.submit(test_go, source)
    if not jobs:
        sys.exit(f"no examples for chapter {chapter or 'all'} in this image")
    return report(jobs)


def report(jobs):
    bad = 0
    for label, job in jobs.items():
        try:
            last = (job.result().strip().splitlines() or ["ok"])[-1]
            print(f"pass  {label}  {last}")
        except Failed as e:
            bad += 1
            print(f"FAIL  {label}\n{e}")
    print(f"{len(jobs)} tests, {bad} failed")
    return bad


def strip_comments(text):
    return re.sub(r"/\*.*?\*/|//[^\n]*", "", text, flags=re.S)


def test_exercise(entry, answer):
    """Check one answer: the words it may not use, its results, its assembly.

    An exercise that is not in C or C++ has its own script in `check`."""
    if "check" in entry:
        sh(["sh", CODE / entry["dir"] / entry["check"], answer], COMPILE)
        return "ok"
    source = next(p for p in sorted(answer.iterdir()) if p.suffix in (".c", ".cc") and p.name != "test.c")
    text = strip_comments(source.read_text())
    for word in entry.get("forbid", []):
        if re.search(word, text):
            raise Failed(f"{source.name} still uses {re.search(word, text)[0]!r}")
    with tempfile.TemporaryDirectory() as tmp:
        exe = pathlib.Path(tmp, "test")
        level, more = entry.get("flags", "-O2"), entry.get("test_flags", [])
        for cc in compilers(entry.get("test_compilers")):
            cpp = source.suffix == ".cc"
            build = [CPP[cc], "-std=c++20", *STRICT] if cpp else [cc, *WARN]
            for flags in ([level, *more], [*SANITIZE, *more]):
                main, answered = pathlib.Path(tmp, "main.o"), pathlib.Path(tmp, "answer.o")
                sh([cc, *WARN, *flags, "-I", CODE / "common", "-c", CODE / entry["dir"] / "test.c", "-o", main])
                sh([*build, *flags, "-I", CODE / "common", "-c", source, "-o", answered], COMPILE)
                sh([build[0], *flags, main, answered, "-o", exe, "-lm", "-lpthread"])
                sh([exe])
            if not X86 and entry.get("asm_x86_only"):
                continue
            asm = sh([*build, level, *more, "-I", CODE / "common", "-S", source, "-o", "-"])
            for word in entry.get("asm_forbid", []):
                if re.search(word, asm):
                    raise Failed(f"{cc} {level}: the results are right, but the code still has "
                                 f"{re.search(word, asm)[0].strip()!r}")
            for word in entry.get("asm_require", []):
                if not re.search(word, asm):
                    raise Failed(f"{cc} {level}: the program runs, but its code has nothing like {word!r}")
    return "ok"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("chapter")
    ap.add_argument("--only", default="")
    ap.add_argument("--exercise", type=int)
    ap.add_argument("--exercises", action="store_true")
    args = ap.parse_args()
    chapter = "" if args.chapter == "all" else f"{args.chapter:0>2}-" if args.chapter.isdigit() else f"{args.chapter}-"
    if args.exercise is None and not args.exercises:
        sys.exit(bool(test_examples(chapter, args.only)))
    entries = [e for e in examples.load().get("exercise", []) if e["id"].startswith(chapter) and examples.here(e)
               and platform.machine() in e.get("machines", [platform.machine()])]
    if args.exercise:
        entry = next((e for e in entries if e["id"] == f"{chapter}{args.exercise}"), None)
        if not entry:
            sys.exit(f"chapter {args.chapter} has no exercise {args.exercise} for this machine")
        try:
            test_exercise(entry, CODE / entry["dir"])
        except Failed as e:
            sys.exit(f"exercise {entry['id']}: not yet\n{e}")
        print(f"exercise {entry['id']}: solved")
        return
    bad = 0
    for entry in entries:
        for answer, should_pass in ((CODE / entry["dir"], False), (CODE / entry["solution"], True)):
            try:
                test_exercise(entry, answer)
                passed, why = True, ""
            except Failed as e:
                passed, why = False, str(e)
            what = "solution passes" if should_pass else "starter fails"
            print(f"{'pass' if passed == should_pass else 'FAIL'}  {entry['id']} {what}")
            if passed != should_pass:
                bad += 1
                print(why or "the starter passes, so the test checks nothing")
            elif not should_pass:  # a starter that does not compile fails for the wrong reason
                print("      " + why.splitlines()[-1][:160])
    print(f"{len(entries)} exercises, {bad} problems")
    sys.exit(bool(bad))


main()
