// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/mail.c
look:
    ldr     w8, [x0, #64]
    cbz     w8, .LBB1_2
    ldr     w0, [x0]
    ret
.LBB1_2:
    mov     w0, #-1
    ret
