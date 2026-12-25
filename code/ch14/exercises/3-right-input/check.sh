#!/bin/sh
# check.sh ANSWER: compare the profile of train.txt with the profile of a day.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
[ "$(wc -l <"$1/train.txt")" -le 40 ] || { echo "train.txt has more than 40 lines"; exit 1; }
awk 'BEGIN { for (i = 0; i < 1000; i++) {
    d = i * 37 % 100
    if (i % 100 == 99) print "c"
    else if (d % 7 == 3) print "r 1"
    else { s = "o"; for (k = 0; k <= i % 5; k++) s = s " " i % 9 + 1; print s }
} }' >"$work/day.txt"
clang -O2 -fprofile-generate "$here/desk.c" -o "$work/desk"
LLVM_PROFILE_FILE=$work/day.raw "$work/desk" <"$work/day.txt"
LLVM_PROFILE_FILE=$work/train.raw "$work/desk" <"$1/train.txt"
for p in day train; do llvm-profdata merge "$work/$p.raw" -o "$work/$p.prof"; done
same=$(llvm-profdata overlap "$work/day.prof" "$work/train.prof" | sed -n 's/.*Edge profile overlap: *\([0-9]*\).*/\1/p')
echo "the two profiles agree to $same%"
[ "$same" -ge 95 ]
