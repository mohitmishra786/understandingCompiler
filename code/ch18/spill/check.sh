#!/bin/sh
# The generated functions give the same sum with both compilers, with and without a full frame.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
cat >main.c <<'C'
#include <stdio.h>
long mix(const volatile long *x);
int main(void)
{
    long x[32];
    for (int i = 0; i < 32; i++)
        x[i] = i * 7 % 13;
    printf("%ld\n", mix(x));
}
C
for n in 8 20 24; do
    awk -v n=$n -f "$here/make.awk" >mix.c
    gcc -O0 main.c mix.c -o want
    for cc in gcc clang; do
        $cc -O2 main.c mix.c -o out
        [ "$(./out)" = "$(./want)" ]
    done
done
cp "$here/make.awk" .
sh "$here/count.sh" gcc | tail -1 | grep -qv ' 0 written'
echo ok
