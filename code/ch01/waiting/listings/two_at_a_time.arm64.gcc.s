// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/waiting.c
two_at_a_time:
    mul     w0, w0, w1
    mul     w2, w2, w3
    mul     w0, w0, w2
    ret
