// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bill.c
bill:
    mul     w8, w1, w0
    mov     w9, #26215
    movk    w9, #26214, lsl #16
    smull   x9, w8, w9
    asr     x10, x9, #34
    add     x9, x10, x9, lsr #63
    add     w8, w8, w9
    add     w0, w8, #25
    ret
