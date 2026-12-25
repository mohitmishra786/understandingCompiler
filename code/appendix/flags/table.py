"""Give each flag to GCC and Clang and print which of the two takes it.

Clang accepts some flags of GCC, warns and does nothing. That does not count."""
import re
import subprocess

REFUSED = "warning: (optimization flag|argument unused|unknown|.*not supported)"


def takes(tool, flag):
    if tool == "gcc" and flag == "-emit-llvm":
        return False  # GCC reads it as -e mit-llvm, a start address for the linker
    command = [tool, "-O2", flag, "one.c", "-o", "/dev/null"]
    if flag != "-S":
        command.append("-c")
    run = subprocess.run(command, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    return not (run.returncode or re.search(REFUSED, run.stdout))


for line in open("flags.txt").read().splitlines():
    if line.startswith("#"):
        print(f"\n**{line[2:]}**\n")
        print("| Flag | What it does | GCC, Clang | MSVC |\n|---|---|---|---|")
    else:
        flag, text, msvc = (part.strip() for part in line.split("|"))
        msvc = f"`{msvc}`" if msvc else ""
        who = [name for name in ("GCC", "Clang") if takes(name.lower(), flag)]
        print(f"| `{flag}` | {text} | {'both' if len(who) == 2 else ''.join(who)} | {msvc} |")
