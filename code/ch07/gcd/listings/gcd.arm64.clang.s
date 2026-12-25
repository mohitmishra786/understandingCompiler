// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/gcd.c
gcd:
    cbz     w1, .LBB0_2
.LBB0_1:
    mov     w8, w0
    mov     w0, w1
    udiv    w9, w8, w1
    msub    w1, w9, w1, w8
    cbnz    w1, .LBB0_1
.LBB0_2:
    ret
