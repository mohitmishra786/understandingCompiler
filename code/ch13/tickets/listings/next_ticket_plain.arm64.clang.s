// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S wrong/ticket.c
next_ticket:
    adrp    x8, last_ticket
    ldr     w9, [x8, :lo12:last_ticket]
    add     w0, w9, #1
    str     w0, [x8, :lo12:last_ticket]
    ret
