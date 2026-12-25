#!/bin/sh
# check.sh ANSWER: the same result from both builds.
set -eu
work=$(mktemp -d)
if grep -v '^//' "$1/mix.rs" | grep -qE 'i64|i128|f64'; then
    echo "stay with i32"; exit 1
fi
for more in "" -O; do
    rustc --edition 2021 $more "$1/mix.rs" -o "$work/mix"
    out=$("$work/mix" 2>/dev/null) || { echo "rustc $more: the program stopped"; exit 1; }
    [ "$out" = "Some(4100) None" ] || { echo "rustc $more: $out"; exit 1; }
done
