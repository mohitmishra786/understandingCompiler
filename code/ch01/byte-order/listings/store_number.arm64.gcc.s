// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bytes.c
store_number:
    mov     w1, 22136
    movk    w1, 0x1234, lsl 16
    str     w1, [x0]
    ret
