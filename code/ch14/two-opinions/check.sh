#!/bin/sh
# GCC must warn with link-time optimization, and be silent without it.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here"/wrong/*.c -o "$work/shop" 2>"$work/plain"
[ ! -s "$work/plain" ]
gcc -std=c17 -O2 -flto "$here"/wrong/*.c -o "$work/shop" 2>"$work/lto"
grep -q 'Wlto-type-mismatch' "$work/lto"
echo ok
