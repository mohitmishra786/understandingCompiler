#!/bin/sh
# check.sh ANSWER: look for line numbers, for a frame pointer and for optimized code.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 $(grep -v '^#' "$1/flags.txt") "$here/queue.c" -o "$work/queue"
[ "$("$work/queue")" = 60 ]
objdump -h "$work/queue" | grep -q '\.debug_line' || { echo "there are no line numbers"; exit 1; }
objdump -d --no-show-raw-insn -M intel --disassemble=wait "$work/queue" >"$work/list"
grep -qE 'mov +rbp,rsp' "$work/list" || { echo "there is no frame pointer"; exit 1; }
if grep -qE 'PTR \[rbp-0x[0-9a-f]+\],rdi' "$work/list"; then echo "this is not optimized"; exit 1; fi
