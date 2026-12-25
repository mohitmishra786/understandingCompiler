// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/dot.c
dot_bytes:
    movi    v27.4s, 0
    cmp     x2, 0
    ble     .L6
    sub     x3, x2, #1
    cmp     x3, 14
    bls     .L7
    mov     v31.16b, v27.16b
    and     x4, x2, -16
    mov     x3, 0
.L4:
    ldr     q30, [x0, x3]
    ldr     q28, [x1, x3]
    add     x3, x3, 16
    zip1    v29.16b, v30.16b, v27.16b  // make x 16 bits wide
    zip2    v30.16b, v30.16b, v27.16b
    sxtl    v26.8h, v28.8b        // and w
    sxtl2   v28.8h, v28.16b
    mul     v29.8h, v29.8h, v26.8h  // multiply
    mul     v30.8h, v30.8h, v28.8h
    saddw   v31.4s, v31.4s, v29.4h  // make it 32 bits wide, and add
    saddw2  v31.4s, v31.4s, v29.8h
    saddw   v31.4s, v31.4s, v30.4h
    saddw2  v31.4s, v31.4s, v30.8h
    cmp     x4, x3
    bne     .L4
    addv    s30, v31.4s
    fmov    w3, s30
    cmp     x2, x4
    beq     .L1
    mov     x5, x4
.L3:
    sub     x6, x2, x4
    sub     x7, x6, #1
    cmp     x7, 6
    bls     .L5
    ldr     d30, [x0, x4]
    and     x7, x6, -8
    ldr     d29, [x1, x4]
    uxtl    v30.8h, v30.8b
    sxtl    v29.8h, v29.8b
    mul     v30.8h, v30.8h, v29.8h
    saddw   v31.4s, v31.4s, v30.4h
    saddw2  v31.4s, v31.4s, v30.8h
    addv    s31, v31.4s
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
    ldrb    w6, [x0, x4]
    add     x5, x5, 6
    ldrsb   w4, [x1, x4]
    madd    w3, w6, w4, w3
    cmp     x2, x5
    ble     .L1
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
    movi    v31.4s, 0
    mov     x4, 0
    mov     x5, 0
    mov     w3, 0
    b       .L3
