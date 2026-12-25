// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/mail.c
put:
    mov     w8, #1
    str     w1, [x0]
    str     w8, [x0, #64]
    ret
