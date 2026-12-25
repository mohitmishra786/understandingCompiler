// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/freight.c
freight:
    cmp     x1, 0
    ble     .L6
    mov     x4, x0
    add     x1, x0, x1, lsl 2
    mov     w6, 3
    mov     x0, 0
.L5:
    ldr     w3, [x4], 4
    cmp     w3, w2
    smaddl  x5, w3, w6, x0
    add     x0, x0, w3, sxtw
    csel    x0, x0, x5, le
    cmp     x4, x1
    bne     .L5
    ret
.L6:
    mov     x0, 0
    ret
