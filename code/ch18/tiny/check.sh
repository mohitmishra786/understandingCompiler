#!/bin/sh
# The passes must not change what a program prints. awk writes random programs and runs them
# before and after the passes.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 -O1 -g -Wall -Wextra -Werror -fsanitize=address,undefined "$here/tiny.c" -o "$work/tiny"
run='$1 == "out" { printf "%d ", val($2) } $2 == "=" { x = val($3); y = val($5)
    s[$1] = NF == 3 ? x : $4 == "+" ? x + y : $4 == "-" ? x - y : x * y }
function val(n) { return n in s ? s[n] : n ~ /^-?[0-9]/ ? n + 0 : length(n) * 7 }'
for seed in $(seq 1 300); do
    awk -v seed="$seed" 'function pick(s) { return substr(s, 1 + int(rand() * length(s)), 1) }
        BEGIN { srand(seed); for (i = 0; i < 9; i++)
            print pick("xyz"), "=", pick("xyzp1234"), pick("+-*"), pick("xyzp1234"); print "out x\nout z" }' >"$work/program"
    want=$("$work/tiny" <"$work/program" | awk "$run")
    for order in 'fold same dead' 'dead same fold' 'same fold same dead dead'; do
        out=$("$work/tiny" $order <"$work/program" | awk '/:$/ { text = ""; next } { text = text $0 "\n" } END { printf "%s", text }' | awk "$run")
        [ "$out" = "$want" ] || { cat "$work/program"; echo "$order: $out, expected $want"; exit 1; }
    done
done
"$work/tiny" fold same dead <"$here/price.txt" | tail -3 | tr -d '\n' | grep -q '  y1 = price0 \* 12  z1 = y1 + y1  out z1'
echo ok
