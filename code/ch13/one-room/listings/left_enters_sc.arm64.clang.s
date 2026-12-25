// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/room.c
left_enters_sc:
    mov     w8, #1
    stlr    w8, [x0]
    add     x8, x0, #64
    ldar    w8, [x8]
    cmp     w8, #0
    cset    w0, eq
    ret
