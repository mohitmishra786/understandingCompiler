#!/bin/sh
# Seven copies must report, and each step takes some time.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/ruler.c" -o "$work/ruler"
"$work/ruler" 0 | awk '/copy/ { n++; if ($3 <= 0) bad = 1 } END { exit !(n == 7 && !bad) }'
echo ok
