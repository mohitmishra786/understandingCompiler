#!/bin/sh
# All options of -O2, given one by one, do not make -O2.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
sh "$here/flags.sh" 2 >"$work/flags"
[ "$(wc -l <"$work/flags")" -gt 80 ]
gcc $(cat "$work/flags") -S -o "$work/options.s" "$here/rain.c"
gcc -O2 -S -o "$work/level.s" "$here/rain.c"
grep -q "%rsp\|\[sp" "$work/options.s"
if grep -q "%rsp\|\[sp" "$work/level.s"; then echo "the level uses the stack"; exit 1; fi
echo ok
