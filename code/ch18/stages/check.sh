#!/bin/sh
# Each step reads the file of the step before, and the program gives the right answer.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
clang -E "$here/water.c" -o water.i
grep -q 'dry = 10 - wet' water.i
clang -O2 -S -emit-llvm water.i -o water.ll
clang -O2 -S water.ll -o water.s
clang -c water.s
clang water.o "$here/main.c" -o water
[ "$(./water)" = '14 0' ]
echo ok
