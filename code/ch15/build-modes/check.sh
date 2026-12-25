#!/bin/sh
# The same answer in each language and each mode.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
same() {
    [ "$2" = "$3" ] || { echo "$1: $2, expected $3"; exit 1; }
}
for more in "" -O "-C opt-level=z"; do
    rustc $more "$here/rust/primes.rs" -o primes
    same "rustc $more" "$(./primes 1000)" 168
done
go build -o primes "$here/go/primes.go"
same go "$(./primes 1000)" 168
for mode in Debug ReleaseSafe ReleaseFast ReleaseSmall; do
    zig build-exe -O $mode --cache-dir "$work/cache" "$here/zig/primes.zig" -femit-bin=primes
    same "zig $mode" "$(./primes 2>&1)" 1270607
done
echo ok
