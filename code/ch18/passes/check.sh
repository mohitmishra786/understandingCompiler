#!/bin/sh
# Many passes run, and the second script works on a folder.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
cp "$here/water.c" .
[ "$(sh "$here/count.sh" | head -1 | cut -d' ' -f1)" -gt 100 ]
mkdir -p some/c && cp "$here/water.c" some/c
[ "$(sh "$here/again.sh" some)" = '1 files, 0 changed' ]
echo ok
