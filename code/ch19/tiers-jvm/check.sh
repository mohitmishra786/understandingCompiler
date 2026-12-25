#!/bin/sh
# full is translated at level 3 and later at level 4.
set -eu
work=$(mktemp -d)
javac -d "$work" "$(dirname "$0")/java/Boxes.java"
cd "$work"
java -Dbox=7 -XX:+PrintCompilation -XX:CompileCommand=dontinline,Boxes::full Boxes 2>/dev/null >log.txt
grep -qE ' 3 +Boxes::full' log.txt
grep -qE ' 4 +Boxes::full' log.txt
javap -c Boxes | grep -q idiv
echo ok
