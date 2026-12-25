# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/sign.cc
below_zero_cpp:
    movmskps eax, xmm0
    and     eax, 1
    ret
