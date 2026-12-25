// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/mail.c
put_release:
    str     w1, [x0]
    mov     w1, 1
    add     x0, x0, 64
    stlr    w1, [x0]
    ret
