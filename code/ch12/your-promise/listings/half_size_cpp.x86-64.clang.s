# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/half.cc
half_size_cpp:
    mov     eax, edi
    shr     eax
    ret
