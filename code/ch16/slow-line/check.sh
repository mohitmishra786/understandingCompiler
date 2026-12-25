#!/bin/sh
# Both compilers compute the same sum.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror "$here/share.c" -o "$work/$cc"
    "$work/$cc" 3 >"$work/$cc.txt"
done
cmp "$work/gcc.txt" "$work/clang.txt"
echo ok
