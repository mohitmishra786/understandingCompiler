# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/change.c
change:
    mulsd   xmm0, xmm1
    subsd   xmm2, xmm0
    movapd  xmm0, xmm2
    ret
