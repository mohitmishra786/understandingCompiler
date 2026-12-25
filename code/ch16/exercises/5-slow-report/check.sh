#!/bin/sh
# check.sh ANSWER: the same report, with at most 20 million instructions.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here/report.c" -o "$work/slow"
gcc -std=c17 -O2 -Wall -Wextra -Werror "$1/report.c" -o "$work/answer"
"$work/slow" >"$work/want"
"$work/answer" | cmp - "$work/want"
count=$(valgrind --tool=cachegrind --cachegrind-out-file=/dev/null "$work/answer" 2>&1 >/dev/null |
    awk '/I +refs/ { gsub(",", "", $NF); print $NF }')
echo "$count instructions"
[ "$count" -le 20000000 ]
