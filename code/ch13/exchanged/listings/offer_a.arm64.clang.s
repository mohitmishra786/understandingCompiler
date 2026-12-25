// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/offer.c
offer_a:
    mov     w8, #12
    mov     w9, #7
    adrp    x10, ready_a
    madd    w8, w0, w8, w9
    adrp    x9, price_a
    mov     w11, #1
    str     w8, [x9, :lo12:price_a]
    str     w11, [x10, :lo12:ready_a]
    ret
