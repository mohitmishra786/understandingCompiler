// GCC 16.2.0, arm64-lse
// gcc -std=c17 -O2 -march=armv8.1-a -S c/lock.c
take_key:
    mov     w2, 1
    swpa    w2, w1, [x0]
    cbz     w1, .L7
.L3:
    ldr     w1, [x0]
    cbnz    w1, .L3
    swpa    w2, w1, [x0]
    cbnz    w1, .L3
.L7:
    ret
