#!/bin/sh
# With nsw the two instructions disappear, and without it they stay.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here/every.c" -o "$work/every"
[ "$("$work/every")" = "128 of 256 are wrong" ]
opt -S -passes=instsimplify "$here/half.ll" -o "$work/out.ll"
[ "$(grep -c 'sdiv' "$work/out.ll")" = 1 ]
[ "$(grep -c 'mul nsw' "$work/out.ll")" = 0 ]
echo ok
