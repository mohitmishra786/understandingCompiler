#!/bin/sh
# check.sh ANSWER: build the files one by one, and look for the call.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here/test.c" "$work"
if [ "$(cat "$1/pixel.h" "$1/pixel.c" "$1/picture.c" | grep -c '150')" != 1 ]; then
    echo "the formula must exist once"; exit 1
fi
for cc in gcc clang; do
    for file in pixel picture; do
        $cc -std=c17 -O2 -Wall -Wextra -Werror -c "$1/$file.c" -o "$work/$file.o"
    done
    $cc -std=c17 -I "$1" -I "$here/../../../common" "$work/test.c" "$work/pixel.o" "$work/picture.o" -o "$work/test"
    "$work/test"
    if nm "$work/picture.o" | grep -q 'U gray'; then
        echo "$cc: picture.o still calls gray in another file"; exit 1
    fi
done
