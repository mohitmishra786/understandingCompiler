#!/bin/sh
# The sanitizers have to find every mistake, and none of the harmless calls.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
gcc -std=c17 -w -g -O1 -fsanitize=undefined,address -fno-sanitize-recover=all "$here/wrong/mistakes.c" -o both
right="" note=", without the two mistakes that are found only on Linux"
set -- "both o 9" "both i 4" "both s 32" "both f 0"
if [ "$(uname)" = Linux ]; then
    # Only here string.h forbids a null pointer for memcpy, and only here is there a memory sanitizer.
    clang -std=c17 -w -g -O0 -fsanitize=memory "$here/wrong/mistakes.c" -o memory
    set -- "$@" "both n 0" "memory u 5"
    right="memory u 11" note=""
fi
for call in "$@"; do
    # shellcheck disable=SC2086 # the three words are arguments
    if ./$call >/dev/null 2>&1; then echo "$call: not found"; exit 1; fi
done
for call in "both o 5" "both i 3" "both s 30" ${right:+"$right"}; do
    # shellcheck disable=SC2086
    ./$call >/dev/null 2>&1 || { echo "$call: a false alarm"; exit 1; }
done
echo "ok$note"
