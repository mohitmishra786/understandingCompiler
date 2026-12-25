#!/bin/sh
# Each program in wrong/ must be refused, and accepted once the size is 8
# or the price is small enough.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
build() { # folder
    gcc -std=c17 -c "$1/header.c" -o c.o 2>/dev/null && echo c
    rustc --edition 2024 --crate-type=lib -A dead_code "$1/header.rs" -o rust.rlib 2>/dev/null && echo rust
    zig build-obj "$1/header.zig" -femit-bin=zig.o 2>/dev/null && echo zig
    go build -o go.exe "$1/header.go" 2>/dev/null && echo go
    true
}
prices() { # folder
    g++ -std=c++20 -c "$1/price.cc" -o p.o 2>/dev/null && echo c++
    rustc --crate-type=lib "$1/price.rs" -o price.rlib 2>/dev/null && echo rust
    zig build-obj "$1/price.zig" -femit-bin=price.o 2>/dev/null && echo zig
    true
}
[ -z "$(build "$here/wrong")" ] || { echo "a wrong size was accepted"; exit 1; }
[ -z "$(prices "$here/wrong")" ] || { echo "an overflow was accepted"; exit 1; }
mkdir right
for f in "$here"/wrong/*; do
    sed -e 's/== 6/== 8/; s/!= 6/!= 8/; s/uint(6/uint(8/; s/30000/3000/; s/30_000/3_000/' "$f" > "right/$(basename "$f")"
done
[ "$(build "$work/right" | tr '\n' ' ')" = "c rust zig go " ] || { echo "a right size was refused"; exit 1; }
[ "$(prices "$work/right" | tr '\n' ' ')" = "c++ rust zig " ] || { echo "a small price was refused"; exit 1; }
echo ok
