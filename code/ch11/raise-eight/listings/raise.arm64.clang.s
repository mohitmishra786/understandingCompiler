// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/raise.c
raise:
    dup     v0.4s, w1
    ldp     q1, q2, [x0]
    add     v1.4s, v1.4s, v0.4s
    add     v0.4s, v2.4s, v0.4s
    stp     q1, q0, [x0]
    ret
