// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/gcd.c
gcd:
    mov     w3, w0
    mov     w0, w1
    cbnz    w1, .L2
    b       .L10
.L11:
    mov     w0, w2
.L2:
    udiv    w2, w3, w0
    msub    w2, w2, w0, w3
    mov     w3, w0
    cbnz    w2, .L11
    ret
.L10:
    mov     w0, w3
    ret
