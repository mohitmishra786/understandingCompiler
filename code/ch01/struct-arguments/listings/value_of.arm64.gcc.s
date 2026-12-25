// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/distance.c
value_of:
    ldr     x0, [x0, 16]
    ret
