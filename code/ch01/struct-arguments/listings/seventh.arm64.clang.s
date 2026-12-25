// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/distance.c
seventh:
    add     x8, x1, x2
    add     x9, x3, x4
    add     x8, x8, x9
    sub     x9, x0, x5
    sub     x8, x9, x8
    add     x0, x8, x6
    ret
