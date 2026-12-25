#!/bin/sh
# Four samples written by hand become three lines and a picture.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
gcc -std=c17 -O2 -Wall -Wextra -Werror "$here/kitchen.c" -o "$work/kitchen"
[ "$("$work/kitchen" 3)" = done ]
cat >"$work/samples" <<'S'
     4011a0 stir
     401210 fry
     401300 main

     4011a4 stir
     401210 fry
     401300 main

     401250 cut
     401300 main

     401310 main

S
awk -f "$here/fold.awk" "$work/samples" | sort >"$work/stacks"
printf 'main 1\nmain;cut 1\nmain;fry;stir 2\n' | cmp - "$work/stacks"
awk -f "$here/draw.awk" "$work/stacks" >"$work/picture"
[ "$(wc -l <"$work/picture")" -eq 3 ]
tail -1 "$work/picture" | grep -q '^\[main-*\]$'
echo ok
