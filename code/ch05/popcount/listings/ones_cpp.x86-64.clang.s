# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -mpopcnt -S -masm=intel cpp/popcount.cc
ones_cpp:
    popcnt  eax, edi
    ret
