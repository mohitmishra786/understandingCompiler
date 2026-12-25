#!/bin/sh
# Both compilers build the same shop.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror "$here/shop.c" -o "$work/$cc"
    "$work/$cc" 2 >"$work/$cc.txt"
done
cmp "$work/gcc.txt" "$work/clang.txt"
echo ok
