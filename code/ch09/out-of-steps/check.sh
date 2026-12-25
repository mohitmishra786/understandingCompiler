#!/bin/sh
# The long computation is refused in each language, and the short one is not.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
build() { # folder
    g++ -std=c++20 -c "$1/steps.cc" -o cpp.o 2>/dev/null && echo cpp
    rustc --crate-type=lib "$1/steps.rs" -o rust.rlib 2>/dev/null && echo rust
    zig build-obj "$1/steps.zig" -femit-bin=zig.o 2>/dev/null && echo zig
    true
}
[ -z "$(build "$here/wrong")" ] || { echo "a long computation was accepted"; exit 1; }
mkdir right
for f in "$here"/wrong/*; do
    grep -vi 'many' "$f" > "right/$(basename "$f")"
done
[ "$(build "$work/right" | tr '\n' ' ')" = "cpp rust zig " ] || { echo "a short computation was refused"; exit 1; }
echo ok
