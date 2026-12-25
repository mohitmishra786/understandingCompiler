// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/change.c
change:
    fmul    d0, d0, d1
    fsub    d0, d2, d0
    ret
