// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/room.c
left_enters_sc:
    mov     w1, 1
    stlr    w1, [x0]
    add     x0, x0, 64
    ldar    w0, [x0]
    cmp     w0, 0
    cset    w0, eq
    ret
