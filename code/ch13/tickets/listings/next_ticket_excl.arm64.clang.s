// Clang 23.1.8, arm64
// clang -std=c17 -O2 -mno-outline-atomics -S c/ticket.c
next_ticket:
    adrp    x8, last_ticket
    add     x8, x8, :lo12:last_ticket
.LBB0_1:
    ldxr    w9, [x8]
    add     w0, w9, #1
    stxr    w9, w0, [x8]
    cbnz    w9, .LBB0_1
    ret
