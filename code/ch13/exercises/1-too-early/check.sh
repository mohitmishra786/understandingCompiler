#!/bin/sh
# check.sh ANSWER: run the test with ThreadSanitizer.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
if grep -q 'memory_order_seq_cst\|atomic_load(\|atomic_store(' "$1/board.c"; then
    echo "a weaker order is enough"; exit 1
fi
for cc in gcc clang; do
    $cc -std=c17 -g -O1 -fsanitize=thread -I "$here/../../../common" "$1/board.c" "$here/test.c" \
        -o "$work/test" -lpthread
    if ! "$work/test" >"$work/report" 2>&1; then
        grep -m1 WARNING "$work/report" || cat "$work/report"
        exit 1
    fi
done
