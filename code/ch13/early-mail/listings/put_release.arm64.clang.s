// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/mail.c
put_release:
    mov     w8, #1
    add     x9, x0, #64
    str     w1, [x0]
    stlr    w8, [x9]
    ret
