// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/swim.c
left_on:
    bic     x0, x0, x1
    fmov    d31, x0
    cnt     v31.8b, v31.8b
    addv    b31, v31.8b
    fmov    w0, s31
    ret
