#!/bin/sh
# check.sh ANSWER: let GCC compare the files while it links, and run the test.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for file in tank gauge; do
    gcc -std=c17 -O2 -flto -Wall -Wextra -Werror -c "$1/$file.c" -o "$work/$file.o"
    grep -q '"tank.h"' "$1/$file.c" || missing=$file
done
gcc -std=c17 -O2 -flto -I "$here/../../../common" "$here/test.c" "$work/tank.o" "$work/gauge.o" -o "$work/test"
"$work/test"
[ -z "${missing:-}" ] || { echo "$missing.c does not include tank.h"; exit 1; }
