// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/distance.c
seventh:
    add     x1, x1, x2
    add     x0, x0, x6
    add     x1, x1, x3
    add     x1, x1, x4
    add     x1, x1, x5
    sub     x0, x0, x1
    ret
