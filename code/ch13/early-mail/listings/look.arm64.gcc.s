// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/mail.c
look:
    add     x1, x0, 64
    ldr     w1, [x1]
    cbz     w1, .L5
    ldr     w0, [x0]
    ret
.L5:
    mov     w0, -1
    ret
