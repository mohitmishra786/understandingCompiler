// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/keep.c
total:
    stp     x29, x30, [sp, -32]!
    mov     x29, sp
    str     x19, [sp, 16]
    add     x19, x0, x0, lsl 2
    bl      tax
    add     x0, x19, x0
    ldr     x19, [sp, 16]
    ldp     x29, x30, [sp], 32
    ret
