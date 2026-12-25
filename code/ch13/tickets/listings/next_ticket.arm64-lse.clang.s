// Clang 23.1.8, arm64-lse
// clang -std=c17 -O2 -march=armv8.1-a -S c/ticket.c
next_ticket:
    mov     w8, #1
    adrp    x9, last_ticket
    add     x9, x9, :lo12:last_ticket
    ldadd   w8, w8, [x9]
    add     w0, w8, #1
    ret
