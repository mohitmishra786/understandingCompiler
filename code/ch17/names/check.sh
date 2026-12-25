#!/bin/sh
# The names in the object files, and how to read them.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/area.* "$work"
cd "$work"
gcc -c area.c -o c.o && nm c.o | grep -q ' T area$'
g++ -c area.cc -o cc.o && nm cc.o | grep -q ' T _Z4areaii$' && nm cc.o | grep -q ' T _Z4aread$'
nm -C cc.o | grep -q 'area(int, int)'
rustc -O --crate-type=lib --emit=obj area.rs -o rs.o && nm rs.o | grep -q 'area'
go tool compile -p shapes -o go.o area.go && go tool nm go.o | grep -q 'shapes.Area'
zig build-obj -O ReleaseFast area.zig -femit-bin=zig.o && nm zig.o | grep -q ' T area_for_c$'
echo ok
