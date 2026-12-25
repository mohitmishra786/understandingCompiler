#!/bin/sh
# At -O2 the answer is 500 for every number of years, and Clang warns.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
printf 'int bonus(int);\nint main(void) { return bonus(20) != 500; }\n' > main.c
for cc in gcc clang; do
    for level in -O0 -O2 -O3; do
        $cc -std=c17 -w $level main.c "$here/wrong/bonus.c" -o bonus
        ./bonus || { echo "$cc $level: 20 years do not give 500"; exit 1; }
    done
done
clang -std=c17 -Wall -c "$here/wrong/bonus.c" -o /dev/null 2>&1 | grep -q Wsometimes-uninitialized ||
    { echo "Clang has no warning"; exit 1; }
echo ok
