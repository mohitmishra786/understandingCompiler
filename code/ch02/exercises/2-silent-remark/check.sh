#!/bin/sh
# Usage: check.sh FOLDER   where FOLDER holds gain.c
set -eu
here=$(dirname "$0")
work=$(mktemp -d)
clang -std=c17 -O2 -Rpass-missed=loop-vectorize -c "$1/gain.c" -o "$work/gain.o" 2> "$work/remarks"
if grep "remark:" "$work/remarks" >&2; then
    echo "Clang still reports a loop that it did not vectorize" >&2
    exit 1
fi
clang -std=c17 -O2 -I "$here/../../../common" "$here/test.c" "$work/gain.o" -o "$work/test"
"$work/test"
