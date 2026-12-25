#!/bin/sh
# The generated program gives one answer at each level.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
mkdir "$work/a" && cd "$work/a"
ln -s "$here/../../common" ../common
awk -v n=50 -f "$here/make.awk" >flat.c
for cc in gcc clang; do
    for level in -O1 -O2 -O3 -Os -Oz; do
        $cc -std=gnu17 $level flat.c -o flat
        ./flat test | grep -q test
    done
done
echo ok
