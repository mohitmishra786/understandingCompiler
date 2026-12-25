// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/last.c
next_price:
    add     w0, w0, 1
    b       price
