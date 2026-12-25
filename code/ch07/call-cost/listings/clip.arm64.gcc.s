// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/clip.c
clip:
    cmp     w0, 100
    mov     w1, 100
    csel    w0, w0, w1, le
    ret
