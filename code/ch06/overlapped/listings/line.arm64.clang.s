// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops \
//   -mcpu=neoverse-n2 -S c/overlapped.c
line:
    cmp     x2, #1
    b.lt    .LBB0_3
    fmov    s1, #1.00000000
.LBB0_2:
    ldr     s2, [x1], #4
    subs    x2, x2, #1
    fmadd   s2, s2, s0, s1
    str     s2, [x0], #4
    b.ne    .LBB0_2
.LBB0_3:
    ret
