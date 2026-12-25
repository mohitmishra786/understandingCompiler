// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/widths.c
from_unsigned:
    uxtw    x0, w0
    ret
