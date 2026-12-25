# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/seventh.c
seventh:
    movzx   eax, dil
    imul    eax, eax, 293
    shr     eax, 11
    ret
