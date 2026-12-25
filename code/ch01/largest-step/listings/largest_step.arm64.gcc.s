// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/step.c
largest_step:
    cmp     x1, 1
    ble     .L4
    mov     x2, x0
    sub     x0, x0, #4
    add     x1, x0, x1, lsl 2
    mov     w0, 0
.L3:
    ldp     w4, w3, [x2], 4
    sub     w3, w3, w4
    cmp     w0, w3
    csel    w0, w0, w3, ge
    cmp     x1, x2
    bne     .L3
    ret
.L4:
    mov     w0, 0
    ret
