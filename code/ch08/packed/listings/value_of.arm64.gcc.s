// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/reading.c
value_of:
    ldr     w0, [x0, 1]
    ret
