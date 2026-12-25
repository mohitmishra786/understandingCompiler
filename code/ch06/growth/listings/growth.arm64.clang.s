// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-unroll-loops -S c/growth.c
growth:
    fmov    s0, #1.00000000
    cmp     x1, #1
    b.lt    .LBB0_2
.LBB0_1:
    ldr     s1, [x0], #4
    subs    x1, x1, #1
    fmul    s0, s0, s1
    b.ne    .LBB0_1
.LBB0_2:
    ret
