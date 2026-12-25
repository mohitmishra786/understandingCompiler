// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/mail.cc
put_cpp:
    str     w2, [x0]
    mov     w0, 1
    stlr    w0, [x1]
    ret
