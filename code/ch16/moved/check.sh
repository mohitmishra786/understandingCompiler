#!/bin/sh
# The program runs for every length of the variable.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=gnu17 -O3 -Wall -Wextra -Werror -I "$here/../../common" "$here/louder.c" "$here/main.c" -o "$work/louder"
for length in 0 100 1000 4000; do
    env -i NAME="$(printf "%${length}s" '' | tr ' ' x)" "$work/louder" | grep -q 'ns, target'
done
echo ok
