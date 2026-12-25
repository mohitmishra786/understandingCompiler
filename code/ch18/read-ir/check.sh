#!/bin/sh
# mem2reg removes all variables from memory and writes one phi.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
clang -O1 -Xclang -disable-llvm-passes -S -emit-llvm "$here/water.c" -o start.ll
[ "$(grep -c alloca start.ll)" = 2 ]
opt -S -passes=mem2reg start.ll -o after.ll
! grep -q alloca after.ll
[ "$(grep -c ' phi ' after.ll)" = 1 ]
echo ok
