// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -march=armv8.3-a -S c/mail.c
look_acquire:
    add     x1, x0, 64
    ldapr   w1, [x1]
    cbz     w1, .L9
    ldr     w0, [x0]
    ret
.L9:
    mov     w0, -1
    ret
