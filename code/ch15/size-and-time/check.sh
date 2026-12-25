#!/bin/sh
# The same words in the same order at each level.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
awk -v words=5000 -f "$here/text.awk" >"$work/text"
for cc in gcc clang; do
    for level in -O0 -O1 -O2 -O3 -Os -Oz; do
        $cc -std=c17 $level -Wall -Wextra -Werror "$here/words.c" -o "$work/words"
        "$work/words" <"$work/text" >"$work/out"
        [ -f "$work/first" ] || cp "$work/out" "$work/first"
        cmp "$work/first" "$work/out"
    done
done
echo ok
