#!/bin/sh
# Each name has the letter that the text explains.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror -c "$here/shop.c" -o shop.o
    nm shop.o | awk '{ print $(NF - 1), $NF }' | sort >seen
    for want in "T pay" "t discount" "W tip" "D open_hours" "d secret" "B visitors" "R greeting" "U puts"; do
        grep -qx "$want" seen
    done
done
echo ok
