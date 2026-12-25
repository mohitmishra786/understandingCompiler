// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/distance.c
weighted_distance:
    fsub    d2, d2, d0
    fsub    d3, d3, d1
    fmul    d2, d2, d2
    fmul    d3, d3, d3
    fadd    d2, d2, d3
    fmul    d0, d2, d4
    ret
