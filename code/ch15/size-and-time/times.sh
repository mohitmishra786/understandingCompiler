# Size of the code and median time for 20 rounds, at each level.
# Usage: bash times.sh gcc
TIMEFORMAT=%U
awk -v words=200000 -f text.awk >text
for level in -O0 -O1 -O2 -O3 -Os -Oz; do
    $1 $level words.c -o words
    size=$(size words | awk 'NR == 2 { print $1 }')
    time=$(for i in $(seq 21); do { time ./words 20 <text >/dev/null; } 2>&1; done |
        sort -n | sed -n '1p;11p;21p' | tr '\n' ' ')
    printf '%-6s%-5s%6d bytes  %s\n' "$1" "$level" "$size" "$time"
done
