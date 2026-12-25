// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/clip.c
clip:
    mov     w8, #100
    cmp     w0, #100
    csel    w0, w0, w8, lt
    ret
