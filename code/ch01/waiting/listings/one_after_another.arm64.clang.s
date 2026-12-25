// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/waiting.c
one_after_another:
    mul     w8, w1, w0
    mul     w8, w8, w2
    mul     w0, w8, w3
    ret
