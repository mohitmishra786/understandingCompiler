// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bytes.c
lowest_byte:
    ldrb    w0, [x0]
    ret
