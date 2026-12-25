"""Read examples.toml and fill in the defaults."""
import os
import pathlib
import sys
import tomllib

CODE = pathlib.Path(__file__).resolve().parent.parent
# The image that runs this script. An example with image = "jit" needs jit.Dockerfile.
IMAGE = os.environ.get("BOOK_IMAGE", "compilers")
LANGUAGE = {".c": "c", ".cc": "c++", ".rs": "rust", ".go": "go", ".zig": "zig", ".cs": "csharp"}
FOLDER = {"c": "C", "cpp": "C++", "rust": "Rust", "go": "Go", "zig": "Zig", "csharp": "C#", "java": "Java",
          "js": "JavaScript"}
COMPILERS = {".c": ["gcc", "clang"], ".cc": ["gcc", "clang"], ".rs": ["rustc"], ".go": ["go"], ".zig": ["zig"]}
FLAGS = {"gcc": "-O2", "clang": "-O2", "msvc": "/O2", "rustc": "-O", "go": "", "zig": "-O ReleaseFast -fomit-frame-pointer"}


def load():
    table = tomllib.loads((CODE / "examples.toml").read_text(encoding="utf-8"))
    for ex in table["example"]:
        ex.setdefault("notes", {})
        stems = set()
        for item in ex.setdefault("listing", []):
            suffix = pathlib.Path(item["source"]).suffix
            item.setdefault("function", item["name"])
            item.setdefault("compilers", COMPILERS[suffix])
            item.setdefault("targets", ["x86-64"])
            stems |= {f"{item['name']}.{t}.{c}" for t in item["targets"] for c in item["compilers"]}
        if unknown := set(ex["notes"]) - stems:
            sys.exit(f"{ex['dir']}: notes for listings that do not exist: {sorted(unknown)}")
    for ex in table.get("exercise", []):  # the listing of a solution lies next to the starter
        starters = [p.name for p in sorted((CODE / ex["dir"]).iterdir()) if p.suffix in COMPILERS and p.name != "test.c"]
        if starters and "no_explorer" not in ex:
            asked = [ex["flags"]] if "flags" in ex else []
            ex.setdefault("explorer", [[name, tool, " ".join([*(asked or [FLAGS[tool]]), *ex.get("test_flags", [])])]
                                       for name in starters for tool in COMPILERS[pathlib.Path(name).suffix]])
        for item in ex.setdefault("listing", []):
            item.setdefault("function", item["name"])
            item.setdefault("compilers", COMPILERS[pathlib.Path(item["source"]).suffix])
            item.setdefault("targets", ["x86-64"])
    return table


def linked(table):
    """The examples and exercises that Compiler Explorer can open."""
    return [e for e in table["example"] + table.get("exercise", []) if "explorer" in e]


def place(entry):
    """The name of its page on the website of the book."""
    return ("exercise-" if "solution" in entry else "") + entry["id"]


def here(entry):
    """Whether this image has the compilers of an example or a program."""
    return entry.get("image", "compilers") == IMAGE


def flags(item, tool):
    return item.get("flags_" + tool, item.get("flags", FLAGS[tool]))
