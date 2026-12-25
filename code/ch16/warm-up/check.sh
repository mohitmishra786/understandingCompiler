#!/bin/sh
# Fresh memory must cost something, on every machine.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/rounds.c" -o "$work/rounds"
"$work/rounds" | awk '$1 == "round" && $2 == 1 { first = $3 } $1 == "median" { m = $2 } END { exit !(first > m) }'
echo ok
