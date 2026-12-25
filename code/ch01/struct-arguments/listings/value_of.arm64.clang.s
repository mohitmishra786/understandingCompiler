// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/distance.c
value_of:
    ldr     x0, [x0, #16]
    ret
