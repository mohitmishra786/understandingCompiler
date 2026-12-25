// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/offer.c
offer:
    add     w0, w0, w0, lsl 1
    adrp    x1, .LANCHOR0
    add     x2, x1, :lo12:.LANCHOR0
    lsl     w0, w0, 2
    add     w0, w0, 7
    str     w0, [x1, #:lo12:.LANCHOR0]
    mov     w0, 1
    str     w0, [x2, 4]
    ret
