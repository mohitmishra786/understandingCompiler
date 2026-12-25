// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/mail.c
look_acquire:
    add     x8, x0, #64
    ldar    w8, [x8]
    cbz     w8, .LBB3_2
    ldr     w0, [x0]
    ret
.LBB3_2:
    mov     w0, #-1
    ret
