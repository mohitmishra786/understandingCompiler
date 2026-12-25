# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -mpopcnt -S -masm=intel cpp/popcount.cc
ones_cpp:
    xor     eax, eax
    popcnt  eax, edi
    ret
