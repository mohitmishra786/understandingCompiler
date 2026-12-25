# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/until_one.cc
until_one_cpp:
    mov     eax, 1
    ret
