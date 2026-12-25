#!/bin/sh
# Usage: check.sh FOLDER   where FOLDER holds answer.s
set -eu
here=$(dirname "$0")
exe=$(mktemp)
if grep -vE '^ *#' "$1/answer.s" | grep -qE 'i?mul'; then
    echo "the answer still multiplies" >&2
    exit 1
fi
gcc -std=c17 -I "$here/../../../common" "$here/test.c" "$1/answer.s" -o "$exe"
"$exe"
