#!/bin/sh
# Our list has the names, places and sizes that readelf finds.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here/sections.c" -o sections
for cc in gcc clang; do
    $cc -O2 -c "$here/price.c" -o price.o
    ./sections price.o | awk '$2 != "at" { sub(/,/, "", $4); print $2, $4, $5 }' >ours
    readelf -SW price.o | sed -n 's/^ *\[ *[0-9]*\] \([^ ]*\) .*/&/p' | sed 's/^ *\[ *[0-9]*\] //' |
        awk '$1 != "NULL" { print $1, $4, $5 }' | while read -r name at size; do
        echo "$name $((0x$at)) $((0x$size))"
    done >theirs
    cmp ours theirs
done
echo ok
