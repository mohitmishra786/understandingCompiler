#!/bin/sh
# Seven sizes, and each share lies between 0 and 100.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/draw.c" -o "$work/draw"
"$work/draw" | awk '/^ +[0-9]+ .*to/ { n++; if ($2 + 0 < 0 || $2 + 0 > 100) bad = 1 } END { exit !(n == 7 && !bad) }'
echo ok
