// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bytes.c
store_number:
    mov     w8, #22136
    movk    w8, #4660, lsl #16
    str     w8, [x0]
    ret
