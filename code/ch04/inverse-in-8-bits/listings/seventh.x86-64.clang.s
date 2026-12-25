# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/seventh.c
seventh:
    imul    eax, edi, 293
    shr     eax, 11
    ret
