#!/bin/sh
# Usage: check.sh FOLDER   where FOLDER holds answer.s
set -eu
here=$(dirname "$0")
exe=$(mktemp)
gcc -std=c17 -I "$here/../../../common" "$here/test.c" "$1/answer.s" -o "$exe"
"$exe"
