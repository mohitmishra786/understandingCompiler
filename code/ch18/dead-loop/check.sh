#!/bin/sh
# dce keeps the counter, and adce removes it.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
clang -O1 -Xclang -disable-llvm-passes -S -emit-llvm "$here/steps.c" -o start.ll
opt -S -passes=mem2reg,dce start.ll -o dce.ll
opt -S -passes=mem2reg,adce start.ll -o adce.ll
[ "$(grep -c ' phi ' dce.ll)" = 3 ]
[ "$(grep -c ' phi ' adce.ll)" = 2 ]
echo ok
