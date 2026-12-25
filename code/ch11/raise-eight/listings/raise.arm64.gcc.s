// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/raise.c
raise:
    ldp     q0, q30, [x0]
    dup     v31.4s, w1
    add     v0.4s, v0.4s, v31.4s
    add     v30.4s, v30.4s, v31.4s
    stp     q0, q30, [x0]
    ret
