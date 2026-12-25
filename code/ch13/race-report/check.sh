#!/bin/sh
# ThreadSanitizer finds the missing release and says nothing when it is there.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
for cc in gcc clang; do
    $cc -std=c17 -g -O1 -fsanitize=thread "$here/wrong/mail.c" -o race -lpthread
    if ./race >/dev/null 2>&1; then echo "$cc: the race was not found"; exit 1; fi
    $cc -std=c17 -g -O1 -DORDER=memory_order_release -fsanitize=thread "$here/wrong/mail.c" -o fine -lpthread
    ./fine >/dev/null 2>&1 || { echo "$cc: a false alarm"; exit 1; }
done
if GO111MODULE=off go run -race "$here/wrong/tickets.go" >/dev/null 2>&1; then
    echo "go: the race was not found"; exit 1
fi
echo ok
