#!/bin/sh
# The three tables hold the same numbers.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
{ echo "const SIZE: usize = 500;"; cat "$here/rust/table.rs"; } > t.rs
{ echo "const SIZE = 500;"; cat "$here/zig/table.zig"; } > t.zig
g++ -std=c++20 -O2 -DSIZE=500 -c "$here/cpp/table.cc" -o cpp.o
rustc -O --crate-type=lib --emit=obj t.rs -o rust.o
zig build-obj -O ReleaseFast t.zig -femit-bin=zig.o
for f in cpp rust zig; do
    section=$(objdump -h $f.o | awk '$3 == "000007d0" {print $2; exit}')
    objcopy -O binary --only-section="$section" $f.o $f.bin
    [ "$(wc -c < $f.bin)" -eq 2000 ] || { echo "$f: no table of 2000 bytes"; exit 1; }
done
cmp cpp.bin rust.bin && cmp cpp.bin zig.bin && echo ok
