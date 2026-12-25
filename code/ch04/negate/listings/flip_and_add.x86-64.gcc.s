# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/negate.c
flip_and_add:
    mov     eax, edi
    neg     eax
    ret
