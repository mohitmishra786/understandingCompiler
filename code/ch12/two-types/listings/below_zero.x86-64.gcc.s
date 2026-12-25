# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/sign.c
below_zero:
    movd    eax, xmm0
    shr     eax, 31
    ret
