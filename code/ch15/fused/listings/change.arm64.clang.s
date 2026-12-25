// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/change.c
change:
    fmsub   d0, d0, d1, d2
    ret
