#!/bin/sh
# Both programs throw machine code away when the assumption behind it fails.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
node --trace-deopt "$here/js/total.js" >"$work/js.txt"
grep -q 'bailout.*overflow.*JSFunction total' "$work/js.txt"
grep -q 'bailout.*wrong map.*JSFunction total' "$work/js.txt"
javac -d "$work" "$here/java/Shop.java"
cd "$work"
java -XX:+PrintCompilation Shop >java.txt
sed '1,/now the second/d' java.txt | grep -q 'Shop::total.*marked for deoptimization'
echo ok
