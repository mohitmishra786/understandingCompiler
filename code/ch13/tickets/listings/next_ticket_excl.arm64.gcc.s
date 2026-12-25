// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -mno-outline-atomics -S c/ticket.c
next_ticket:
    adrp    x1, .LANCHOR0
    add     x1, x1, :lo12:.LANCHOR0
.L3:
    ldxr    w0, [x1]
    add     w0, w0, 1
    stxr    w2, w0, [x1]
    cbnz    w2, .L3
    ret
