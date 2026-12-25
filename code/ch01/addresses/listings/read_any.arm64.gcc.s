// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/addresses.c
read_any:
    ldr     w0, [x0, x1, lsl 2]
    ret
