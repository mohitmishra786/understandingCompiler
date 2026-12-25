# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/change.c
change:
    vmulsd  xmm0, xmm0, xmm1
    vsubsd  xmm0, xmm2, xmm0
    ret
