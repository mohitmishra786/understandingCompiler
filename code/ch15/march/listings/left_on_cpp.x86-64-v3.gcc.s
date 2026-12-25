# GCC 16.2.0, x86-64-v3
# g++ -std=c++20 -O2 -march=x86-64-v3 -S -masm=intel cpp/left_on.cc
left_on_cpp:
    xor     eax, eax
    andn    rsi, rsi, rdi
    popcnt  rax, rsi
    ret
