#!/bin/sh
# The same result from the shared library and from an object file.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/*.c "$work"
cd "$work"
for cc in gcc clang; do
    $cc -std=c17 -O2 -fPIC -shared -Wall -Wextra -Werror tax.c -o libtax.so
    $cc -std=c17 -O2 -Wall -Wextra -Werror shop.c -L. -ltax -Wl,-rpath,"$work" -o shop
    $cc -std=c17 -O2 shop.c tax.c -o alone
    ./shop >a
    ./alone >b
    cmp a b
    rm libtax.so
    if ./shop >a 2>&1; then exit 1; fi # without the library it does not start
done
echo ok
