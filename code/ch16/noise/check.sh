#!/bin/sh
# Every sample must be in the table once.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/samples.c" -o "$work/samples"
"$work/samples" | awk '/%.* [0-9]+ +[0-9]+$/ && !/below/ { a += $(NF - 1); b += $NF } END { exit !(a == 10000 && b == 10000) }'
echo ok
