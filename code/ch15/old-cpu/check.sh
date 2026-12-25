#!/bin/sh
# Each build works where the processor has what it needs.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -O3 "$here/meters.c" -o "$work/meters"
[ "$("$work/meters" | tail -1)" = "499 meters" ]
[ "$(uname -m)" = x86_64 ] || { echo ok; exit 0; }
gcc -O3 -march=x86-64-v4 -mprefer-vector-width=512 "$here/meters.c" -o "$work/meters"
if grep -q avx512vl /proc/cpuinfo; then
    [ "$("$work/meters" | tail -1)" = "499 meters" ]
else
    if "$work/meters" >"$work/out" 2>&1; then echo "it should have crashed"; exit 1; fi
    [ "$(head -1 "$work/out")" = start ]
fi
echo ok
