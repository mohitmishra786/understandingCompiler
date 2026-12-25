# Clang 23.1.8, x86-64-v3
# clang++ -std=c++20 -O2 -march=x86-64-v3 -S -masm=intel cpp/change.cc
change_cpp:
    vfnmadd213sd xmm0, xmm1, xmm2
    ret
