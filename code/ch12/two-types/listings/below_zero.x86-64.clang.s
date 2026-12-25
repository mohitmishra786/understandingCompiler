# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/sign.c
below_zero:
    movmskps eax, xmm0
    and     eax, 1
    ret
