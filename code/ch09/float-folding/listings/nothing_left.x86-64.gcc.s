# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/floats.c
nothing_left:
    subsd   xmm0, xmm0
    ret
