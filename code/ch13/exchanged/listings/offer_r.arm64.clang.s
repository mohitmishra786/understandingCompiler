// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/offer.c
offer_r:
    mov     w8, #12
    mov     w9, #7
    mov     w10, #1
    madd    w8, w0, w8, w9
    adrp    x9, price_a
    str     w8, [x9, :lo12:price_a]
    adrp    x8, ready_a
    add     x8, x8, :lo12:ready_a
    stlr    w10, [x8]
    ret
