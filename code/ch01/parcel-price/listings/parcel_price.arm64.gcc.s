// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/parcel.c
parcel_price:
    cmp     w0, 20
    bgt     .L8
    lsl     w0, w0, 1
    ret
.L8:
    stp     x29, x30, [sp, -32]!
    mov     x29, sp
    str     w0, [sp, 28]
    bl      ask_for_help
    ldr     w0, [sp, 28]
    ldp     x29, x30, [sp], 32
    lsl     w0, w0, 1
    ret
