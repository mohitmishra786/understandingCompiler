// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-unroll-loops -S c/growth.c
growth:
    cmp     x1, 0
    ble     .L4
    add     x1, x0, x1, lsl 2
    fmov    s0, 1.0e+0
.L3:
    ldr     s31, [x0], 4
    fmul    s0, s0, s31
    cmp     x0, x1
    bne     .L3
    ret
.L4:
    fmov    s0, 1.0e+0
    ret
