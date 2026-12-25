// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/swim.c
left_on:
    bic     x8, x0, x1
    fmov    d0, x8
    cnt     v0.8b, v0.8b
    addv    b0, v0.8b
    fmov    w0, s0
    ret
