#!/bin/sh
# Both ways end. The times are only in the measurement.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for cc in gcc clang; do
    $cc -std=c17 -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/share.c" -o "$work/share" -lpthread
    "$work/share" parts | grep -q '^parts .* ms$'
    "$work/share" next | grep -q '^next .* ms$'
done
echo ok
