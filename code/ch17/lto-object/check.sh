#!/bin/sh
# With -flto the object file holds no machine code, and the program works all the same.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
gcc -O2 -flto -c "$here/tax.c" -o tax.o
[ "$(size -A tax.o | awk '$1 == ".text" { print $2 }')" = 0 ]
readelf -SW tax.o | grep -q gnu.lto_
clang -O2 -flto -c "$here/tax.c" -o bc.o
[ "$(head -c 2 bc.o)" = BC ]
printf '#include <stdio.h>\nint tax(int);\nint main(void) { printf("%%d\\n", tax(1000)); }\n' >main.c
gcc -O2 -flto main.c tax.o -o main
[ "$(./main)" = 190 ]
echo ok
