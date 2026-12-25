// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/total.c
total_far:
    stp     x29, x30, [sp, -48]!
    mov     x29, sp
    stp     x19, x20, [sp, 16]
    cmp     x1, 0
    ble     .L4
    stp     x21, x22, [sp, 32]
    mov     x21, x1
    mov     x22, x0
    mov     x19, 0
    mov     x20, 0
.L3:
    ldr     w0, [x22, x19, lsl 2]
    add     x19, x19, 1
    bl      clip
    add     x20, x20, w0, sxtw
    cmp     x21, x19
    bne     .L3
    mov     x0, x20
    ldp     x21, x22, [sp, 32]
    ldp     x19, x20, [sp, 16]
    ldp     x29, x30, [sp], 48
    ret
.L4:
    mov     x20, 0
    mov     x0, x20
    ldp     x19, x20, [sp, 16]
    ldp     x29, x30, [sp], 48
    ret
