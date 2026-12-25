# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/until_one.cc
until_one_cpp:
    mov     eax, 1
    ret
