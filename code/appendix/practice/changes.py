"""Make the changes of appendix B and look for the answers in the assembly.

A row has: number, source, what is replaced, function, flags, and then for
GCC and for Clang the words that the function must have and must not have."""
import os
import pathlib
import re
import shutil
import subprocess
import tempfile

CODE = pathlib.Path(os.environ.get("CODE", pathlib.Path(__file__).resolve().parents[2]))
SCALAR = "-O2 -fno-tree-vectorize"
LABEL = ("<string.h>", '<string.h>\nchar label[] = "fragile";')
ROOT = "#include <math.h>\ndouble root(void) { return sqrt(%s); }\n"
CHANGES = [
    (1, "ch01/add/c/add.c", [("int", "float")], "add", "-O2", ("addss", "lea"), ("addss", "lea")),
    (2, "ch01/addresses/c/addresses.c", [("long i)", "int i)")], "read_any", "-O2", ("movsxd", ""), ("movsxd", "")),
    (3, "ch02/who-stopped-it/c/smooth.c", [("restrict ", "")], "blur", "-O2", None, ("mulps", "")),
    (4, "ch02/no-call-left/c/fare.c", [("static ", "")], "discount", "-O2", ("ret", ""), ("ret", "")),
    (4, "ch02/no-call-left/c/fare.c", [("static ", "")], "fare", "-O2", ("log_fare", "discount"), ("log_fare", "discount")),
    (5, "ch03/traffic-light/c/light.c", [("30;", "10;"), ("return 2;", "return 20;"), ("25;", "30;"), ("return 3;", "return 40;")],
     "seconds", "-O2", ("cmov", r"\*4\+|CSWTCH"), ("cmov", "switch")),
    (6, "ch03/one-comparison/c/range.c", [(">= 13", ">= 0")], "is_teen", "-O2", ("cmp", "sub|lea|add"), ("cmp", "sub|lea|add")),
    (7, "ch04/div-by-7/c/week.c", [("days / 7", "days / 14")], "weeks", "-O2", ("imul", "sub|div"), (r"\bmul", "sub|div")),
    (8, "ch04/divisible-by-5/c/five.c", [("x % 5 == 0", "x % 6 == 0")], "fits_five", "-O2", ("ror", "div"), ("ror", "div")),
    (9, "ch05/rotate/c/rotate.c", [("x << 7 | x >> 25", "(x << 7) + (x >> 25)")], "rotate_7", "-O2", ("rol", "sh[lr]"), ("rol", "sh[lr]")),
    (9, "ch05/rotate/c/rotate.c", [("x << 7 | x >> 25", "x * 128 | x / 33554432")], "rotate_7", "-O2", ("rol", "sh[lr]"), ("rol", "sh[lr]")),
    (10, "ch05/vowel/c/vowel.c", [("== 'u';", "== 'u' || c == 'y';")], "is_vowel", "-O2", ("17842449", ""), ("17842449", "")),
    (11, "ch06/moved-out/c/fade.c", [("if (p[i] > 0)", "")], "share", SCALAR, (r"(?s)div.*\.L\d+:.*add.*j", r"(?s)\.L8:.*div"), (r"(?s)div.*\.LBB", "")),
    (12, "ch06/blocked-by-store/c/scale.c", [("long n, const uint32_t *k", "long n, const uint16_t *k")], "scale", SCALAR,
     (r"(?s)movzx.*\.L3:", ""), (r"(?s)movzx.*imul", "")),
    (13, "ch07/gcd/c/gcd.c", [("a % b)", "a % b) + 1"), ("return a;", "return 0;")], "gcd", "-O2", ("div", "call"), ("div", "call")),
    (14, "ch07/digit-sum/c/digits.c", [("10 + digit_sum(", "10 - digit_sum(")], "digit_sum", SCALAR, ("neg", "call"), ("call", "")),
    (15, "ch08/scratch-buffer/c/scratch.c", [("    free(s);\n", "")], "length", "-O2", ("sub", "malloc"), ("sub", "malloc")),
    (17, "ch09/known-text/c/text.c", [LABEL, ('strlen("fragile")', "strlen(label)")], "label_width", "-O2", ("strlen", ""), ("strlen", "")),
    (17, "ch09/known-text/c/text.c", [(LABEL[0], LABEL[1].replace("char", "const char")), ('strlen("fragile")', "strlen(label)")],
     "label_width", "-O2", ("lea", "strlen"), ("lea", "strlen")),
    (18, ROOT % "2.0", [], "root", "-O2", ("movs|LC", "sqrt"), ("movs|LC", "sqrt")),
    (18, ROOT % "-1.0", [], "root", "-O2", ("sqrt", ""), ("sqrt", "")),
    (19, "ch10/cheaper/c/cheaper.c", [("int", "float")], "cheaper", "-O2", ("minss", ""), ("minss", "")),
    (20, "ch10/cheaper/c/cheaper.c", [("int", "float"), ("a < b ?", "a <= b ?")], "cheaper", "-O2", ("andnps", "minss"), ("andnps", "minss")),
    (21, "ch11/raise-eight/c/raise.c", [("8", "7")], "raise", "-O2", (r"rdi\+24\], esi", r"\bj"), (r"rdi \+ 24\], esi", r"\bj")),
    (22, "ch11/count-commas/c/count.c", [("long commas", "unsigned char commas"), ("long found", "unsigned char found")], "commas", "-O2",
     ("psubb", "punpck"), ("psubb|paddb", "punpck")),
    (23, "ch12/counters/c/twice.c", [], "twice", SCALAR + " -fwrapv", (r"(?s)\.L3:.*movsxd", ""), (r"(?s)\.LBB\w+:.*movsxd", "")),
    (24, "ch12/too-late/c/copy.c", [], "copy_all", "-O2 -fno-delete-null-pointer-checks", ("cmp", ""), ("cmp", "")),
    (25, "ch13/tickets/c/ticket.c", [("relaxed", "seq_cst")], "next_ticket", "-O2", ("lock xadd", "fence"), (r"lock\s+xadd", "fence")),
    (26, "ch13/one-key/c/lock.c", [("release", "seq_cst")], "give_back", "-O2", ("xchg", ""), ("xchg", "")),
    (27, "ch14/one-setting/c/total.c", [("extern int every;", "static int every = 1;")], "total", "-O2", ("add", "every"), ("add", "every")),
    (28, "ch14/one-tariff/cpp/tariff.cc", [('#include "tariff.h"', "")], "total_letters", "-std=c++20 -O2", ("letter5price", ""), ("call", "letter5price")),
    (29, "ch15/tuned/c/tuned.c", [], "visitor", "-Os", ("inc", "add"), ("inc", "add")),
    (30, "ch15/fused/c/change.c", [], "change", "-std=c17 -O2 -march=x86-64-v3", ("vsubsd", "fn?m"), ("vfnm", "vsubsd")),
    (31, "ch16/kept/c/kept.c", [('volatile("" : :', '("" : :')], "used", "-O2", ("6", ""), ("6", "")),
    (31, "ch16/kept/c/kept.c", [('volatile("" : "+r"', '("" : "+r"')], "hidden", "-O2", (r"(?s)271828.*\.L17:", r"(?s)\.L17:.*271828"), (r"(?s)271828.*\.LBB", r"(?s)\.LBB\w+:.*271828")),
    (32, "ch16/counted/c/bill.c", [("590 : 0", "512 : 0")], "bill", SCALAR, ("setg", "cmov"), ("setg", "cmov")),
    (33, "ch17/visibility/c/total.c", [], "total", "-O2", ("imul", "call"), ("imul", "call")),
    (34, "ch17/one-relocation/c/patch.c", [("uint64_t words = (target - place)", "int64_t words = (int64_t)(target - place)")], "patch_arm", "-O2",
     ("cmovns", ""), ("cmovns", "")),
    (35, "ch18/read-ir/water.c", [("dry < 0", "dry > 7"), ("dry = 0", "dry = 7")], "water", "-O2 -emit-llvm", None, ("llvm.smin", "br")),
    (36, "ch18/may-alias/c/bill.c", [("double *mean", "char *mean")], "bill_mean", "-O2", (r"(?s)\[rdi\].*\[rdi\]", ""), (r"(?s)\[rdi\].*\[rdi\]", "")),
    (37, "ch19/guarded-call/c/guard.c", [], "total_guarded", "-O3 -fno-tree-vectorize", (r"(?s)cmp.*plain.*\.L\d+:", r"(?s)\.L\d+:.*plain"), (r"(?s)plain.*\.LBB", r"(?s)\.LBB\w+:.*plain")),
    (38, "ch19/guarded-call/cpp/guard.cc", [], "price_virtual", "-std=c++20 -O2 -fno-devirtualize-speculatively", (r"jmp.*\[", "cmp"), None),
]


def changed(source, pairs):
    """The text of the source after the change, and its folder."""
    if "\n" in source:
        return source, CODE / "ch09"
    text = (CODE / source).read_text()
    for old, new in pairs:
        assert old in text, (source, old)
        text = text.replace(old, new)
    folder = (CODE / source).parent
    if "tariff.h" in str(pairs):
        text = (folder / "tariff.h").read_text().replace(" final", "") + text
    return text, folder


def translate(tool, source, pairs, flags):
    text, folder = changed(source, pairs)
    name = "x.cc" if source.endswith(".cc") else "x.c"
    with tempfile.TemporaryDirectory() as place:
        (pathlib.Path(place) / name).write_text(text)
        done = subprocess.run([tool, *flags.split(), f"-I{folder}", "-S", "-masm=intel", name, "-o", "-"],
                              cwd=place, capture_output=True, text=True, check=True)
    return done.stdout


def body(name, listing):
    """The instructions and the labels of one function, without comments."""
    if "define " in listing:
        return re.search(rf"^define[^\n]*@{name}\(.*?^}}", listing, re.M | re.S)[0]
    text = re.search(rf'^"?(?:_Z\d+)?{name}(?:RK\w+)?"?:.*?(?=^\s+\.size|^\.LFE|^\.Lfunc_end)', listing, re.M | re.S)[0]
    lines = (re.sub(r"\s+#.*", "", line) for line in text.splitlines()[1:])
    return "\n".join(line for line in lines if re.match(r"\s+[a-z]|\.L\w+:", line))


def check(number, tool, name, listing, has, hasnt):
    text = body(name, listing)
    good = re.search(has, text) and not (hasnt and re.search(hasnt, text))
    if not good:
        print(text)
    print(f"{number:2} {tool:5} {name}: {'as in the book' if good else 'NOT AS IN THE BOOK'}")
    return bool(good)


def escapes(size):
    """Does make([]byte, size) go to the heap in Go?"""
    with tempfile.TemporaryDirectory() as place:
        text = (CODE / "ch08/escape-go/go/points.go").read_text().replace("100000", str(size))
        path = pathlib.Path(place) / "points.go"
        path.write_text(text)
        done = subprocess.run(["go", "build", "-gcflags=-m", str(path)], cwd=place, capture_output=True, text=True, check=True)
    return f"make([]byte, {size}) escapes to heap" in done.stderr


def main():
    good = [escapes(65537) and not escapes(65536)]
    print(f"16 go    large: {'as in the book' if good[0] else 'NOT AS IN THE BOOK'}")
    for number, source, pairs, name, flags, *wanted in CHANGES:
        for tool, want in zip(("gcc", "clang"), wanted):
            if want:
                good.append(check(number, tool, name, translate(tool, source, pairs, flags), *want))
    return not all(good)


if __name__ == "__main__":
    if not shutil.which("clang"):
        raise SystemExit("this needs GCC, Clang and Go")
    raise SystemExit(main())
