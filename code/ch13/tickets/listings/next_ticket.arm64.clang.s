// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ticket.c
next_ticket:
    stp     x29, x30, [sp, #-16]!
    adrp    x1, last_ticket
    add     x1, x1, :lo12:last_ticket
    mov     w0, #1
    mov     x29, sp
    bl      __aarch64_ldadd4_relax
    add     w0, w0, #1
    ldp     x29, x30, [sp], #16
    ret
