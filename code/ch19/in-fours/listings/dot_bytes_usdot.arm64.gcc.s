// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -march=armv8.6-a -S c/dot.c
dot_bytes:
    cmp     x2, 0
    ble     .L6
    sub     x3, x2, #1
    cmp     x3, 14
    bls     .L7
    movi    v31.4s, 0
    and     x4, x2, -16
    mov     x3, 0
.L4:
    ldr     q30, [x0, x3]
    ldr     q29, [x1, x3]
    usdot   v31.4s, v30.16b, v29.16b  // 16 products, added in fours
    add     x3, x3, 16
    cmp     x4, x3
    bne     .L4
    addv    s30, v31.4s
    fmov    w3, s30
    cmp     x2, x4
    beq     .L1
    dup     d30, v31.d[1]
    mov     x5, x4
    add     v31.2s, v30.2s, v31.2s
.L3:
    sub     x6, x2, x4
    sub     x7, x6, #1
    cmp     x7, 6
    bls     .L5
    ldr     d30, [x0, x4]
    and     x7, x6, -8
    ldr     d29, [x1, x4]
    usdot   v31.2s, v30.8b, v29.8b
    addp    v31.2s, v31.2s, v31.2s
    fmov    w3, s31
    cmp     x6, x7
    beq     .L1
    add     x5, x5, x7
.L5:
    ldrb    w7, [x0, x5]
    add     x4, x5, 1
    ldrsb   w6, [x1, x5]
    madd    w3, w7, w6, w3
    cmp     x2, x4
    ble     .L1
    ldrb    w7, [x0, x4]
    add     x6, x5, 2
    ldrsb   w4, [x1, x4]
    madd    w3, w7, w4, w3
    cmp     x2, x6
    ble     .L1
    ldrb    w7, [x0, x6]
    add     x4, x5, 3
    ldrsb   w6, [x1, x6]
    madd    w3, w7, w6, w3
    cmp     x2, x4
    ble     .L1
    ldrb    w7, [x0, x4]
    add     x6, x5, 4
    ldrsb   w4, [x1, x4]
    madd    w3, w7, w4, w3
    cmp     x2, x6
    ble     .L1
    ldrsb   w7, [x1, x6]
    add     x4, x5, 5
    ldrb    w6, [x0, x6]
    madd    w3, w7, w6, w3
    cmp     x2, x4
    ble     .L1
    ldrsb   w6, [x1, x4]
    add     x5, x5, 6
    ldrb    w4, [x0, x4]
    madd    w3, w6, w4, w3
    cmp     x5, x2
    bge     .L1
    ldrb    w2, [x0, x5]
    ldrsb   w0, [x1, x5]
    madd    w3, w2, w0, w3
.L1:
    mov     w0, w3
    ret
.L6:
    mov     w3, 0
    mov     w0, w3
    ret
.L7:
    movi    v31.2s, 0
    mov     x4, 0
    mov     x5, 0
    mov     w3, 0
    b       .L3
