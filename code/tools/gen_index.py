"""Write INDEX.md and the Compiler Explorer link of each README.

Usage: python3 tools/gen_index.py [--check]

--check fails when a file is out of date, when an example lacks a part, or
when a listing shows a function that no test calls.
"""
import re
import sys

import explorer
import table as examples

CODE = examples.CODE
MARK = "<!-- explorer -->"
check = "--check" in sys.argv
problems = []


def write(path, text):
    if path.is_file() and path.read_text() == text:
        return
    if check:
        problems.append(f"{path.relative_to(CODE)} is out of date, run make index")
    else:
        path.write_text(text)


table = examples.load()
out = ["# Examples", "", "Made by `make index` from [examples.toml](examples.toml). The last column opens the",
       "example in Compiler Explorer.", ""]
chapter = None
for e in sorted(table["example"], key=lambda e: e["id"]):
    if e["id"].split("-")[0] != chapter:
        chapter = e["id"].split("-")[0]
        out += ["", f"## Chapter {int(chapter)}" if chapter.isdigit() else f"## Appendix {chapter}", "",
                "| Example | Question | What it shows | Languages | Try it |", "|---|---|---|---|---|"]
    here = CODE / e["dir"]
    languages = [name for folder, name in examples.FOLDER.items() if (here / folder).is_dir()]
    link = explorer.link(e) if "explorer" in e else ""
    out.append(f"| {e['id']} | [{e['title']}]({e['dir']}/README.md) | {e['idea']} | {', '.join(languages)} | "
               f"{f'[open]({link})' if link else e.get('no_explorer', '')} |")
    if not link and not e.get("no_explorer"):
        problems.append(f"{e['dir']}: no Compiler Explorer link and no reason why")
    readme = here / "README.md"
    text = readme.read_text() if readme.is_file() else ""
    for heading in ("## Question", "## Hint", "## Explanation", "## Answer"):
        if heading not in text:
            problems.append(f"{e['dir']}/README.md: no section {heading[3:]!r}")
    if text:
        text = re.sub(rf"\n*{MARK}.*", "", text, flags=re.S).rstrip() + "\n"
        if link:
            text += f"\n{MARK}\n[Open this example in Compiler Explorer]({link})\n"
        write(readme, text)
    tests = [*here.glob("test/*"), *here.glob("go/*.go"), *here.glob(e.get("check", "test/none"))]
    called = "\n".join(t.read_text() for t in tests)
    if not called:
        problems.append(f"{e['dir']}: no test")
    for item in e["listing"]:
        if not re.search(rf"\b{re.escape(item['function'])}\b", called) and not item.get("untested"):
            problems.append(f"{e['dir']}: no test names {item['function']}")
out += ["", "# Exercises", "", "| Exercise | Task | Solution | Try it |", "|---|---|---|---|"]
for x in sorted(table.get("exercise", []), key=lambda x: x["id"]):
    out.append(f"| {x['id']} | [{x['title']}]({x['dir']}/) | [solution]({x['solution']}/) | "
               + (f"[open]({explorer.link(x)}) |" if "explorer" in x else "|"))
write(CODE / "INDEX.md", "\n".join(out) + "\n")
print("\n".join(problems))
print(f"{len(table['example'])} examples, {len(table.get('exercise', []))} exercises, {len(problems)} problems")
sys.exit(bool(problems))
