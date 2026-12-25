// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/room.c
left_enters:
    mov     w1, 1
    str     w1, [x0]
    add     x0, x0, 64
    ldr     w0, [x0]
    cmp     w0, 0
    cset    w0, eq
    ret
