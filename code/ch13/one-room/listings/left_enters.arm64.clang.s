// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/room.c
left_enters:
    mov     w8, #1
    str     w8, [x0]
    ldr     w8, [x0, #64]
    cmp     w8, #0
    cset    w0, eq
    ret
