#!/bin/sh
# Usage: check.sh FOLDER   where FOLDER holds answer.gdb. For x86-64.
set -eu
here=$(dirname "$0")
work=$(mktemp -d)
gcc -std=c17 -O2 "$here/vault.c" -o "$work/vault"
gdb -q -batch -x "$1/answer.gdb" "$work/vault" > "$work/out" 2>&1 || true
code=$(sed -n 's/^code \([0-9]*\)$/\1/p' "$work/out")
if ! grep -q "^\$[0-9]* = $code\$" "$work/out"; then
    cat "$work/out" >&2
    echo "the debugger never printed the number" >&2
    exit 1
fi
