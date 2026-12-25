// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/less.c
less_signed:
    cmp     w0, w1
    cset    w0, lt
    ret
