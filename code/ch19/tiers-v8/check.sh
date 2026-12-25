#!/bin/sh
# full is translated by Maglev, and block at last by Turbofan.
set -eu
here=$(dirname "$0")
work=$(mktemp -d)
node --trace-opt --no-concurrent-recompilation \
	"$here/js/boxes.js" 7 >"$work/log.txt"
grep -q 'completed compiling.*full.*MAGLEV' "$work/log.txt"
grep -q 'completed compiling.*block.*TURBOFAN' "$work/log.txt"
echo ok
