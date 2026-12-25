#!/bin/sh
# Both compilers, both orders of the files, and a name that nobody defines.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here/link.c" -o link
for cc in gcc clang; do
    $cc -O2 -c "$here/price.c" -o price.o
    $cc -O2 -c "$here/tax.c" -o tax.o
    [ "$(./link 1000 price.o tax.o)" = "price(1000) = 1190" ]
    [ "$(./link 50 tax.o price.o)" = "price(50) = 59" ]
    if ./link 1 price.o 2>message; then exit 1; fi
    grep -q 'undefined reference to `tax' message
done
echo ok
