// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/distance.c
weighted_distance:
    fsub    d1, d3, d1
    fsub    d0, d2, d0
    fmul    d1, d1, d1
    fmadd   d0, d0, d0, d1
    fmul    d0, d4, d0
    ret
