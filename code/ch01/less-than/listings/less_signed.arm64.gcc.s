// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/less.c
less_signed:
    cmp     w0, w1
    cset    w0, lt
    ret
