#!/bin/sh
# check.sh ANSWER: link both orders. There may be an error, or a wrong line.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$1/logbook.c" "$1/storage.c" "$here/main.c" "$work"
cd "$work"
gcc -std=c17 -O2 -fno-inline -Wall -Wextra -Werror -c main.c logbook.c storage.c
ar rcs liblogbook.a logbook.o
ar rcs libstorage.a storage.o
printf '80 boxes\nnearly full\n95 boxes\n' >want
gcc main.o -L. -llogbook -lstorage -o one && ./one | cmp - want
gcc main.o -L. -lstorage -llogbook -o two && ./two | cmp - want
