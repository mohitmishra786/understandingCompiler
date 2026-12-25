# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/mask.c
choose:
    mov     eax, edi
    sub     edi, 1
    neg     eax
    and     edi, edx
    and     eax, esi
    or      eax, edi
    ret
