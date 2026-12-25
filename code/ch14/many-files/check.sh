#!/bin/sh
# Write a small set of files, and build it in three ways.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here/make.awk" "$here/Makefile" "$work"
cd "$work"
awk -v files=5 -f make.awk
for more in "" "-flto" "-flto=thin"; do
    rm -f ./*.o prog
    make -s CC=clang F="-O2 $more" L=-fuse-ld=lld
    set +e
    ./prog
    echo "$more $?" | sed 's/.* //' >>results
    set -e
done
[ "$(sort -u results | wc -l)" -eq 1 ] || { cat results; exit 1; }
echo ok
