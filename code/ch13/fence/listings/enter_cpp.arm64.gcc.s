// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/room.cc
enter_cpp:
    mov     w2, 1
    str     w2, [x0]
    dmb     ish
    ldr     w0, [x1]
    cmp     w0, 0
    cset    w0, eq
    ret
