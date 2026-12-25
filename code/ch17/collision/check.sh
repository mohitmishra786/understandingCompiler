#!/bin/sh
# Two object files are refused, and of two archives the first one wins.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/*.c "$work"
cd "$work"
gcc -std=c17 -Wall -Wextra -Werror -c shop.c logbook.c storage.c
if gcc shop.o logbook.o storage.o -o shop 2>message; then exit 1; fi
grep -q 'multiple definition' message
ar rcs liblogbook.a logbook.o && ar rcs libstorage.a storage.o
gcc shop.o -L. -llogbook -lstorage -o shop && [ "$(./shop)" = "level 3" ]
gcc shop.o -L. -lstorage -llogbook -o shop && [ "$(./shop)" = "level 80" ]
echo ok
