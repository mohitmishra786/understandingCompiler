#!/bin/sh
# check.sh ANSWER: build menu.c with the flags of the answer, and ask `size`.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 $(grep -v '^#' "$1/flags.txt") "$here/menu.c" -o "$work/menu"
[ "$("$work/menu")" = "4530 1250" ]
size=$(size "$work/menu" | awk 'NR == 2 { print $1 }')
echo "$size bytes of code and constants"
[ "$size" -le 1110 ]
