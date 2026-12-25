#!/bin/sh
# check.sh ANSWER: the library has one visible function, and it computes the same as before.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
printf '#include <stdio.h>\nunsigned checksum(const unsigned char *, int);\n' >main.c
printf 'int main(void) { printf("%%u\\n", checksum((const unsigned char *)"hello", 5)); }\n' >>main.c
gcc -std=c17 -O2 "$here/checksum.c" main.c -o before
gcc -std=c17 -O2 -fPIC -shared -Wall -Wextra -Werror "$1/checksum.c" -o libchecksum.so
gcc -std=c17 -O2 main.c -L. -lchecksum -Wl,-rpath,"$work" -o after
./before >want
./after | cmp - want
seen=$(nm -D --defined-only libchecksum.so | awk '{ print $NF }')
echo "visible:" $seen
[ "$seen" = checksum ]
