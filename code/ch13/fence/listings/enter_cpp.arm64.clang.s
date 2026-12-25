// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/room.cc
enter_cpp:
    mov     w8, #1
    str     w8, [x0]
    dmb     ish
    ldr     w8, [x1]
    cmp     w8, #0
    cset    w0, eq
    ret
