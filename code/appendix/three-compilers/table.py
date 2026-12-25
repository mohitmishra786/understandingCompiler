"""Print the answers of three compilers as a table, read from their listings.

The number behind each answer counts the instructions of the function."""
import pathlib
import re

# function, question, section, words that a "yes" has, words that it does not have
QUESTIONS = [
    ("seventh", "Divide by 7 without a division?", "4.10", "", "idiv"),
    ("smaller", "Choose without a jump?", "5.5", "cmov", ""),
    ("rotate", "See a rotation in two shifts?", "5.8", r"\bro[lr]", ""),
    ("load_big", "Make one load of four?", "5.8", "bswap|movbe", ""),
    ("to_hundred", "Compute a loop in advance?", "9.1", "5050", ""),
    ("up_to", "Replace 1 + 2 + ... + n by a formula?", "6.13", "imul", ""),
    ("sum_ints", "Add several `int` at once?", "11.1", "paddd", ""),
    ("sum_floats", "Add several `float` at once?", "11.4", "addps", ""),
    ("clear", "Call `memset` for a loop of zeros?", "6.13", "memset", ""),
    ("gcd", "Turn a call at the end into a jump?", "7.6", "", "call"),
    ("digit_sum", "The same with an addition behind it?", "7.7", "", "call"),
    ("is_larger", "Answer `x + 1 > x` in advance?", "12.2", "", "cmp|lea|inc"),
    ("checked_late", "Drop a check behind the use?", "12.4", "", "test|cmp"),
    ("paid_twice", "Trust that types do not share a place?", "12.6", r"\beax, eax|\+rax\]|rax\*2", ""),
    ("borrowed", "Leave out `malloc` and `free`?", "8.12", "", "malloc"),
]
LISTINGS = pathlib.Path(__file__).parent / "listings"


def answer(name, target, tool, has, hasnt):
    lines = (LISTINGS / f"{name}.{target}.{tool}.s").read_text().splitlines()
    code = [s for s in lines if re.match(r" +[a-z]", s)]
    text = "\n".join(code)
    yes = bool(re.search(has, text)) and not (hasnt and re.search(hasnt, text))
    return f"{'yes' if yes else 'no'}, {len(code)}"


print("| Question | Section | GCC | Clang | MSVC |\n|---|---|---|---|---|")
for name, question, section, has, hasnt in QUESTIONS:
    cells = [answer(name, "x86-64", t, has, hasnt) for t in ("gcc", "clang")]
    cells.append(answer(f"{name}_msvc", "x86-64-windows", "msvc", has, hasnt))
    print(f"| {question} | {section} | {' | '.join(cells)} |")
