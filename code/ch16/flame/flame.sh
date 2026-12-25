# From a program to a flame graph in text. Usage: sh flame.sh fp, or sh flame.sh dwarf
gcc -O2 -g -fno-omit-frame-pointer kitchen.c -o kitchen
perf record -q -e task-clock -c 1000000 --call-graph $1 -o perf.data ./kitchen 20000 >/dev/null 2>&1
perf script -i perf.data -F ip,sym 2>/dev/null | awk -f fold.awk |
    sed -nE 's/^.*main;/main;/; /^main/p' | awk '$NF > 20' | sort >stacks
cat stacks
awk -f draw.awk stacks
