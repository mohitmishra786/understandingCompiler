# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lowest.c
only_lowest:
    mov     eax, edi
    neg     eax
    and     eax, edi
    ret
