// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -mstrict-align -S c/reading.c
value_of:
    ldrb    w1, [x0, 1]
    ldrb    w2, [x0, 2]
    orr     x2, x1, x2, lsl 8
    ldrb    w1, [x0, 3]
    ldrb    w0, [x0, 4]
    orr     x1, x2, x1, lsl 16
    orr     w0, w1, w0, lsl 24
    ret
