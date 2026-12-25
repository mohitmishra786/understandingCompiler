# GCC 16.2.0, x86-64-v3
# gcc -std=gnu17 -O2 -march=x86-64-v3 -S -masm=intel c/change.c
change:
    vfnmadd132sd xmm0, xmm2, xmm1
    ret
