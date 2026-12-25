// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/waiting.c
one_after_another:
    mul     w0, w0, w1
    mul     w0, w0, w2
    mul     w0, w0, w3
    ret
