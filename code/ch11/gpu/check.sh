#!/bin/sh
# The C version runs here. The CUDA version is only compiled, because this
# machine has no graphics card.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
for cc in gcc clang; do
    $cc -std=c17 -O3 -Wall -Wextra -Werror -I ../../common test/test.c saxpy.c -o "$tmp/test"
    "$tmp/test"
done
clang --target=nvptx64-nvidia-cuda -O2 -S saxpy.c -o "$tmp/c.ptx"
clang --target=amdgcn-amd-amdhsa -mcpu=gfx1100 -nogpulib -O2 -S saxpy.c -o "$tmp/c.s"
clang -x cuda --cuda-device-only -nogpuinc -nogpulib --cuda-gpu-arch=sm_75 -O2 -S saxpy.cu -o "$tmp/cu.ptx"
grep -q '\.entry' "$tmp/cu.ptx"
echo ok
