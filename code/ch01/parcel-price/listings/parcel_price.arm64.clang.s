// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/parcel.c
parcel_price:
    stp     x29, x30, [sp, #-32]!
    str     x19, [sp, #16]
    mov     w19, w0
    cmp     w0, #21
    mov     x29, sp
    b.lt    .LBB0_2
    bl      ask_for_help
.LBB0_2:
    lsl     w0, w19, #1
    ldr     x19, [sp, #16]
    ldp     x29, x30, [sp], #32
    ret
