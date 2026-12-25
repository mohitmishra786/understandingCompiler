# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/half.cc
half_size_cpp:
    mov     eax, edi
    sar     eax
    ret
