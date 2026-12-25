// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/addresses.c
read_any:
    ldr     w0, [x0, x1, lsl #2]
    ret
