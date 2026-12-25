# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/distance.c
weighted_distance:
    subsd   xmm2, xmm0
    subsd   xmm3, xmm1
    mulsd   xmm3, xmm3
    mulsd   xmm2, xmm2
    addsd   xmm2, xmm3
    mulsd   xmm2, xmm4
    movapd  xmm0, xmm2
    ret
