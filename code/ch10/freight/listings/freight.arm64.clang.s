// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
//   -fno-unroll-loops -S c/freight.c
freight:
    cmp     x1, #1
    b.lt    .LBB0_4
    mov     x8, xzr
.LBB0_2:
    ldrsw   x9, [x0], #4
    add     x10, x9, x9, lsl #1
    cmp     w9, w2
    csel    x9, x10, x9, gt
    subs    x1, x1, #1
    add     x8, x9, x8
    b.ne    .LBB0_2
    mov     x0, x8
    ret
.LBB0_4:
    mov     x8, xzr
    mov     x0, x8
    ret
