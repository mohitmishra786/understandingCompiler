#!/bin/sh
# Only the needed file comes along, and the order of the arguments counts.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/*.c "$work"
cd "$work"
gcc -std=c17 -O2 -Wall -Wextra -Werror -c tax.c ship.c thanks.c shop.c
ar rcs libshop.a tax.o ship.o thanks.o
gcc shop.o -L. -lshop -o shop
[ "$(./shop)" = 190 ]
nm shop | grep -q ' T tax$'
if nm shop | grep -qE ' (ship|thanks)$'; then exit 1; fi
if gcc -L. -lshop shop.o -o wrong 2>message; then exit 1; fi
grep -q 'undefined reference' message
echo ok
