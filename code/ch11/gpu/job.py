"""Run bench.cu on a rented graphics card and print the result.

push.sh puts the sources into FILES, because only this file is sent.
"""
import os
import pathlib
import subprocess

FILES = {}

for name, text in FILES.items():
    pathlib.Path(name).write_text(text)
os.environ["PATH"] += ":/usr/local/cuda/bin"
COMMANDS = [
    "date -u +%F",
    "nvidia-smi --query-gpu=name,driver_version --format=csv,noheader | sed -n 1p",
    "nvcc --version | grep release",
    "gcc --version | sed -n 1p",
    "grep -m1 'model name' /proc/cpuinfo",
    "gcc -std=c17 -O3 -Dscale_and_add=scale_and_add_c -c saxpy.c",
    "nvcc -O3 bench.cu saxpy.o -o bench",
    "CUDA_VISIBLE_DEVICES=0 ./bench",
    "nvcc -O3 -arch=sm_75 -cubin saxpy.cu -o saxpy.cubin",
    "cuobjdump -sass saxpy.cubin | grep -o '/.0[0-9a-f]*.. .*;' | grep -v NOP",
]
with open("card.txt", "w") as out:
    for command in COMMANDS:
        r = subprocess.run(command, shell=True, text=True, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT)
        text = f"$ {command}\n{r.stdout}"
        print(text, flush=True)
        out.write(text)
        if r.returncode:
            raise SystemExit(f"exit {r.returncode}: {command}")
