# Change the order of the blocks in a finished program, after a run
# has counted them.
gcc -O2 -Wl,--emit-relocs parcels.c -o parcels
llvm-bolt parcels -instrument -instrumentation-file="$PWD/counts" \
    -o counting >/dev/null 2>&1
./counting >/dev/null
llvm-bolt parcels -data=counts -reorder-blocks=ext-tsp -dyno-stats \
    -o faster 2>&1 |
    grep -E ' : (executed instructions|taken branches)' | sort -u
./parcels
./faster
