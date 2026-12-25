// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/share.c
share_out:
    mov     x2, x0
    sdiv    x0, x0, x1
    msub    x1, x0, x1, x2
    ret
