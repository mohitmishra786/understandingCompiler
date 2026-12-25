"""Print a table of instructions with the times from the models of llvm-mca.

Usage: python3 table.py LIST TARGET CPU...

A line of the list has an instruction and what it does. For each CPU the
table gets the latency and the cycles from one start to the next."""
import re
import subprocess
import sys

NAMES = {"znver4": "Zen 4", "sapphirerapids": "Sapphire Rapids", "neoverse-n2": "Neoverse N2"}
path, target, *cpus = sys.argv[1:]
lines = open(path).read().splitlines()
items = [line.split(" | ") for line in lines if " | " in line]


def times(cpu):
    """Latency and reciprocal throughput of each instruction in the list."""
    code = [".intel_syntax noprefix"] if target == "x86-64" else []
    code += ["next:", *(item[0] for item in items)]
    command = ["llvm-mca", f"--mtriple={target.replace('-', '_')}", f"-mcpu={cpu}", "-instruction-tables"]
    run = subprocess.run(command, input="\n".join(code) + "\n", text=True, capture_output=True)
    rows = re.findall(r"^ +\d+ +(\d+) +([\d.]+|-) ", run.stdout.split("Resources:")[0], re.M)
    assert len(rows) == len(items), run.stderr
    return [f"{latency}, {float(start):g}" for latency, start in rows]


columns = [times(cpu) for cpu in cpus]
number = 0
for line in lines:
    if line.startswith("#"):
        print(f"\n**{line[2:]}**\n")
        print(f"| Instruction | What it does | {' | '.join(NAMES[c] for c in cpus)} |")
        print("|---|---|" + "---|" * len(cpus))
    else:
        code, text = line.split(" | ")
        print(f"| `{code}` | {text} | {' | '.join(c[number] for c in columns)} |")
        number += 1
