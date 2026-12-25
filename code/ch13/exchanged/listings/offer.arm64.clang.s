// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/offer.c
offer:
    mov     w8, #12
    mov     w9, #7
    adrp    x10, ready
    madd    w8, w0, w8, w9
    adrp    x9, price
    mov     w11, #1
    str     w11, [x10, :lo12:ready]
    str     w8, [x9, :lo12:price]
    ret
