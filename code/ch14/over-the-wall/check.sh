#!/bin/sh
# Build the program in each language, and compare the answers.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp -R "$here/cpp" "$here/rust" "$here/go" "$here/zig" "$here/mixed" "$work"
same() {
    [ "$2" = "$3" ] || { echo "$1: $2, expected $3"; exit 1; }
}
for cc in g++ clang++; do
    $cc -std=c++20 -O2 -Wall -Wextra -Werror "$work/cpp/station.cc" -o "$work/st"
    same $cc "$("$work/st")" 23
done
cd "$work/rust"
rustc -O --crate-type rlib sensor.rs
for more in "" "-C lto=thin" "-C lto=fat"; do
    rustc -O $more --extern sensor=libsensor.rlib station.rs
    same "rustc $more" "$(./station)" "23 23"
done
cd "$work/go"
GO111MODULE=on go build -o st .
same go "$(./st)" 23
cd "$work/zig"
zig build-exe -O ReleaseFast --cache-dir "$work/cache" station.zig
same zig "$(./station 2>&1)" 23
cd "$work/mixed"
for lto in "" -flto; do
    zig build-exe -O ReleaseFast -lc $lto --cache-dir "$work/cache" warmest.zig sensor.c
    same "zig and C $lto" "$(./warmest 2>&1)" 60
done
clang -O2 -flto=thin -c sensor.c
rustc -O -C linker-plugin-lto -C linker=clang -C link-arg=-fuse-ld=lld -C link-arg=sensor.o warmest.rs
same "rustc and C" "$(./warmest)" 60
echo ok
