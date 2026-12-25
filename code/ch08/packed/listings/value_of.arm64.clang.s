// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/reading.c
value_of:
    ldur    w0, [x0, #1]
    ret
