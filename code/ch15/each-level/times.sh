# The size of `sunny` and its time for one day, at each level.
# Usage: bash times.sh gcc -O0 -O1 -O2
cc=$1
shift
gcc -O2 -c bench.c -o bench.o
for level in "$@"; do
    $cc $level -c c/sunny.c -o sunny.o
    size=$(nm -S sunny.o | awk '/ sunny$/ { print $2 }')
    gcc bench.o sunny.o -o bench
    ./bench "$cc $level, $((16#$size)) bytes"
done
