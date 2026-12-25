// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/share.c
share_out:
    sdiv    x8, x0, x1
    msub    x1, x8, x1, x0
    mov     x0, x8
    ret
