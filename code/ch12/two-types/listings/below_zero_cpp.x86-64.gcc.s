# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/sign.cc
below_zero_cpp:
    movd    eax, xmm0
    shr     eax, 31
    ret
