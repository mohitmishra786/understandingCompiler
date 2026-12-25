#!/bin/sh
# There are 16 sizes, they are not all equal, and the compiler is not better than the best one.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/shop.c "$here"/sizes.sh "$work"
cd "$work"
for cc in gcc clang; do
    sh sizes.sh $cc | awk 'NR == 1 { best = $1 } NR == 2 { worst = $1 } NR == 3 { own = $1 }
        END { exit !(best < worst && own >= best) }'
    [ "$(wc -l <all.txt)" -eq 16 ]
done
echo ok
