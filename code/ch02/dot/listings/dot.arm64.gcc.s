// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/dot.c
dot:
    cmp     x2, 0
    ble     .L4
    movi    v0.2s, #0
    mov     x3, 0
.L3:
    ldr     s31, [x0, x3, lsl 2]
    ldr     s30, [x1, x3, lsl 2]
    add     x3, x3, 1
    fmul    s30, s31, s30
    fadd    s0, s0, s30
    cmp     x2, x3
    bne     .L3
    ret
.L4:
    movi    v0.2s, #0
    ret
