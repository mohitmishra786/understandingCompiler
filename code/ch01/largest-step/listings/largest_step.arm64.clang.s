// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S c/step.c
largest_step:
    cmp     x1, #2
    b.lt    .LBB0_4
    mov     x8, x0
    mov     w0, wzr
    sub     x9, x1, #1
    add     x8, x8, #4
.LBB0_2:
    ldp     w11, w10, [x8, #-4]
    add     x8, x8, #4
    sub     w10, w10, w11
    cmp     w10, w0
    csel    w0, w10, w0, gt
    subs    x9, x9, #1
    b.ne    .LBB0_2
    ret
.LBB0_4:
    mov     w0, wzr
    ret
