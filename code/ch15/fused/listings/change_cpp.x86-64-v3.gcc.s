# GCC 16.2.0, x86-64-v3
# g++ -std=c++20 -O2 -march=x86-64-v3 -S -masm=intel cpp/change.cc
change_cpp:
    vfnmadd132sd xmm0, xmm2, xmm1
    ret
