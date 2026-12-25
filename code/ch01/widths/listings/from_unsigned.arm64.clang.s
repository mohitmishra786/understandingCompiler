// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/widths.c
from_unsigned:
    mov     w0, w0
    ret
