// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/keep.c
total:
    stp     x29, x30, [sp, #-32]!
    str     x19, [sp, #16]
    mov     x29, sp
    add     x19, x0, x0, lsl #2
    bl      tax
    add     x0, x0, x19
    ldr     x19, [sp, #16]
    ldp     x29, x30, [sp], #32
    ret
