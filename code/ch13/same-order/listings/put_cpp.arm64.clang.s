// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/mail.cc
put_cpp:
    mov     w8, #1
    str     w2, [x0]
    stlr    w8, [x1]
    ret
