// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/cheaper.c
cheaper:
    cmp     w1, w0
    csel    w0, w1, w0, le
    ret
