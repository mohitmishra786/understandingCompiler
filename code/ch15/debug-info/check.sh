#!/bin/sh
# Debug information may not change the instructions.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for cc in gcc clang; do
    for g in "" -g; do
        $cc -std=c17 -O2 -Wall -Wextra -Werror $g "$here/tour.c" -o "$work/tour$g"
        [ "$("$work/tour$g")" = 18 ]
        objcopy -O binary -j .text "$work/tour$g" "$work/text$g"
    done
    cmp "$work/text" "$work/text-g"
done
echo ok
