#!/bin/sh
# The program sees every other processor. The times are only in the measurement.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=gnu17 -O2 -Wall -Wextra -Werror -I "$here/../../common" "$here/distance.c" -o "$work/distance" -lpthread
[ "$("$work/distance" | grep -c '^from 0 to')" -eq $(($(getconf _NPROCESSORS_ONLN) - 1)) ]
echo ok
