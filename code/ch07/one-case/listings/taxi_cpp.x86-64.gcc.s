# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/fare.cc
taxi_cpp:
    lea     eax, [8+rdi*4]
    ret
