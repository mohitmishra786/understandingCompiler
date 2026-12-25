// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -fno-if-conversion \
//   -fno-if-conversion2 -fno-tree-loop-if-convert -S c/freight.c
freight:
    cmp     x1, 0
    ble     .L6
    mov     x3, x0
    add     x1, x0, x1, lsl 2
    mov     w5, 3
    mov     x0, 0
    b       .L5
.L9:
    add     x3, x3, 4
    smaddl  x0, w4, w5, x0
    cmp     x3, x1
    beq     .L1
.L5:
    ldr     w4, [x3]
    cmp     w4, w2
    bgt     .L9
    add     x3, x3, 4
    add     x0, x0, w4, sxtw
    cmp     x3, x1
    bne     .L5
.L1:
    ret
.L6:
    mov     x0, 0
    ret
