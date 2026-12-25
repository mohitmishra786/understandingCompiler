// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ticket.c
next_ticket:
    stp     x29, x30, [sp, -16]!
    adrp    x1, .LANCHOR0
    mov     w0, 1
    mov     x29, sp
    add     x1, x1, :lo12:.LANCHOR0
    bl      __aarch64_ldadd4_relax
    add     w0, w0, 1
    ldp     x29, x30, [sp], 16
    ret
