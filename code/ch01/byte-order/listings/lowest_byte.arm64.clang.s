// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bytes.c
lowest_byte:
    ldrb    w0, [x0]
    ret
