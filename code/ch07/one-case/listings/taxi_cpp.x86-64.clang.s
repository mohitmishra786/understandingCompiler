# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/fare.cc
taxi_cpp:
    lea     eax, [4*rdi + 8]
    ret
