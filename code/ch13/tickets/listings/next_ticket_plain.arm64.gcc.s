// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S wrong/ticket.c
next_ticket:
    adrp    x1, .LANCHOR0
    ldr     w0, [x1, #:lo12:.LANCHOR0]
    add     w0, w0, 1
    str     w0, [x1, #:lo12:.LANCHOR0]
    ret
