// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bill.c
bill:
    mul     w1, w0, w1
    mov     w0, 26215
    movk    w0, 0x6666, lsl 16
    smull   x0, w1, w0
    asr     x0, x0, 34
    sub     w0, w0, w1, asr 31
    add     w0, w0, w1
    add     w0, w0, 25
    ret
