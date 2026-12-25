#!/bin/sh
# Build a table of SIZE numbers in three languages, 5 times each, and print the
# median in milliseconds. "nothing" is the time for a table of one number.
set -eu
now() { date +%s%N; }
line() { # name size command...
    name=$1 size=$2; shift 2
    for run in 1 2 3 4 5; do
        start=$(now); "$@" > log 2>&1 || { cat log; exit 1; }; end=$(now)
        echo $(((end - start) / 1000000))
    done | sort -n | sed -n 3p | { read -r ms; printf '%-8s %8s %8s\n' "$name" "$size" "$ms"; }
}
printf '%-8s %8s %8s\n' '' numbers ms
for size in 1 1000 10000 100000; do
    { echo "const SIZE: usize = $size;"; cat rust/table.rs; } > t.rs
    { echo "const SIZE = $size;"; cat zig/table.zig; } > t.zig
    line g++ $size g++ -std=c++20 -O2 -fconstexpr-ops-limit=999999999 -fconstexpr-loop-limit=999999 -DSIZE=$size -c cpp/table.cc -o t.o
    line clang++ $size clang++ -std=c++20 -O2 -fconstexpr-steps=999999999 -DSIZE=$size -c cpp/table.cc -o t.o
    line rustc $size rustc -O --crate-type=lib t.rs
    line zig $size zig build-obj -O ReleaseFast t.zig --cache-dir cache-$size-$(now)
done
