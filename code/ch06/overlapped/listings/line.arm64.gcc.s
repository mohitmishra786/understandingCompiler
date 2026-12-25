// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/overlapped.c
line:
    cmp     x2, 0
    ble     .L1
    mov     x3, 0
    fmov    s31, 1.0e+0
.L3:
    ldr     s30, [x1, x3, lsl 2]
    fmul    s30, s0, s30
    fadd    s30, s30, s31
    str     s30, [x0, x3, lsl 2]
    add     x3, x3, 1
    cmp     x2, x3
    bne     .L3
.L1:
    ret
