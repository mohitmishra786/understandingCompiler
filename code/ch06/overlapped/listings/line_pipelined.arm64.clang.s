// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops \
//   -mcpu=neoverse-n2 -mllvm -aarch64-enable-pipeliner -S \
//   c/overlapped.c
line:
    cmp     x2, #1
    b.lt    .LBB0_9
    ldr     s4, [x1], #4
    fmov    s1, #1.00000000
    subs    x8, x2, #1
    b.eq    .LBB0_8
    ldr     s2, [x1], #4
    subs    x8, x8, #1
    b.eq    .LBB0_7
    fmadd   s5, s4, s0, s1
.LBB0_4:
    ldr     s3, [x1], #4
    subs    x8, x8, #1
    b.eq    .LBB0_6
    str     s5, [x0], #4
    fmadd   s5, s2, s0, s1
    fmov    s2, s3
    b       .LBB0_4
.LBB0_6:
    fmov    s4, s2
    fmov    s2, s3
    str     s5, [x0], #4
.LBB0_7:
    fmadd   s3, s4, s0, s1
    fmov    s4, s2
    str     s3, [x0], #4
.LBB0_8:
    fmadd   s0, s4, s0, s1
    str     s0, [x0], #4
.LBB0_9:
    ret
