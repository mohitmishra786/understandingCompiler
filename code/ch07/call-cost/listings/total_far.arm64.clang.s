// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/total.c
total_far:
    stp     x29, x30, [sp, #-48]!
    cmp     x1, #1
    str     x21, [sp, #16]
    mov     x29, sp
    stp     x20, x19, [sp, #32]
    b.lt    .LBB0_3
    mov     x19, x1
    mov     x20, x0
    mov     x21, xzr
.LBB0_2:
    ldr     w0, [x20], #4
    bl      clip
    add     x21, x21, w0, sxtw
    subs    x19, x19, #1
    b.ne    .LBB0_2
    b       .LBB0_4
.LBB0_3:
    mov     x21, xzr
.LBB0_4:
    ldp     x20, x19, [sp, #32]
    mov     x0, x21
    ldr     x21, [sp, #16]
    ldp     x29, x30, [sp], #48
    ret
