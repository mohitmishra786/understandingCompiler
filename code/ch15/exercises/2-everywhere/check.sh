#!/bin/sh
# check.sh ANSWER: look for instructions that an x86-64-v2 processor does not have.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 $(grep -v '^#' "$1/flags.txt") "$here/crowd.c" -o "$work/crowd"
objdump -d --no-show-raw-insn -M intel "$work/crowd" >"$work/list"
if grep -E 'ymm|zmm|[[:space:]]v[a-z0-9]+ ' "$work/list" | head -3 | grep .; then
    echo "these instructions are newer than x86-64-v2"; exit 1
fi
grep -q 'popcnt' "$work/list" || { echo "popcnt is missing"; exit 1; }
[ "$("$work/crowd")" -gt 3000 ]
