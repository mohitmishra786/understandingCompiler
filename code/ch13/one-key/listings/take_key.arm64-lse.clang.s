// Clang 23.1.8, arm64-lse
// clang -std=c17 -O2 -march=armv8.1-a -S c/lock.c
take_key:
    mov     w8, #1
.LBB0_1:
    swpa    w8, w9, [x0]
    cbz     w9, .LBB0_3
.LBB0_2:
    ldr     w9, [x0]
    cbnz    w9, .LBB0_2
    b       .LBB0_1
.LBB0_3:
    ret
