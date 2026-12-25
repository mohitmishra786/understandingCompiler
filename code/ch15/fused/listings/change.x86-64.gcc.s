# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/change.c
change:
    mulsd   xmm0, xmm1
    subsd   xmm2, xmm0
    movapd  xmm0, xmm2
    ret
