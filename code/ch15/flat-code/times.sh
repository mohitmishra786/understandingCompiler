# Programs with many functions, where each runs once in a round.
# Usage: bash times.sh gcc 20000
awk -v n="$2" -f make.awk >flat.c
for level in -O1 -O2 -O3 -Os -Oz; do
    $1 $level -w flat.c -o flat
    size=$(size flat | awk 'NR == 2 { print int($1 / 1000) }')
    ./flat "$1 $level, $size kB"
done
