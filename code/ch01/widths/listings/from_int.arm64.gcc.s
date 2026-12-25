// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/widths.c
from_int:
    sxtw    x0, w0
    ret
