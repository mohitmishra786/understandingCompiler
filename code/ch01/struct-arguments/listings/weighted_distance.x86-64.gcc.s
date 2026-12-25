# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/distance.c
weighted_distance:
    subsd   xmm2, xmm0
    subsd   xmm3, xmm1
    mulsd   xmm2, xmm2
    mulsd   xmm3, xmm3
    addsd   xmm2, xmm3
    movapd  xmm0, xmm2
    mulsd   xmm0, xmm4
    ret
