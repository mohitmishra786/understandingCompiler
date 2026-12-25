#!/bin/sh
# The same results in C, Rust and Zig. The Go program tests itself.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
cat >main.c <<'C'
int water(int wet);
int main(void)
{
    for (int wet = -1000; wet < 1000; wet++)
        if (water(wet) != (wet < 10 ? (10 - wet) * 2 : 0))
            return 1;
}
C
gcc -O2 main.c "$here/water.c" -o c && ./c
rustc -O --crate-type=staticlib -C panic=abort -o librs.a "$here/water.rs" 2>/dev/null
gcc main.c librs.a -o rs && ./rs
zig build-obj -O ReleaseFast "$here/water.zig" -femit-bin=zig.o
gcc main.c zig.o -o z && ./z
[ "$(go run "$here/water.go" 2>&1)" = '14 0' ]
echo ok
