// GCC 16.2.0, arm64-lse
// gcc -std=c17 -O2 -march=armv8.1-a -S c/ticket.c
next_ticket:
    adrp    x1, .LANCHOR0
    mov     w0, 1
    add     x1, x1, :lo12:.LANCHOR0
    ldadd   w0, w0, [x1]
    add     w0, w0, 1
    ret
