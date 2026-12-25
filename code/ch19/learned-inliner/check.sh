#!/bin/sh
# The pinned Clang knows the option and has no model. The comparison itself is a measurement,
# because it loads another compiler.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
echo 'int main(void) { return 0; }' >"$work/main.c"
clang -Oz -mllvm -enable-ml-inliner=release -c "$work/main.c" -o "$work/main.o" 2>&1 |
    grep -q 'Could not setup Inlining Advisor'
sh -n "$here/libraries.sh"
echo ok
