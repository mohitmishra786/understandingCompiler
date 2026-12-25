#!/bin/sh
# A long name must stop the program, and a short one must work.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
for cc in gcc clang; do
    for flags in "-D_FORTIFY_SOURCE=3" "-fstack-protector-strong"; do
        $cc -O2 $flags "$here/show.c" "$here/wrong/badge.c" -o "$work/badge"
        [ "$("$work/badge" grace)" = Grace ]
        if "$work/badge" "a name that is far too long for a badge" >"$work/out" 2>&1; then
            echo "$cc $flags: nobody noticed"; exit 1
        fi
    done
done
echo ok
