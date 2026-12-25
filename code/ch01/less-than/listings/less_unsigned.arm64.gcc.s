// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/less.c
less_unsigned:
    cmp     w0, w1
    cset    w0, cc
    ret
