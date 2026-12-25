# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/floats.c
nothing_left:
    subsd   xmm0, xmm0
    ret
