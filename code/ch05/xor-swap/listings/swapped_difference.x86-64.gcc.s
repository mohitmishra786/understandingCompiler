# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swap.c
swapped_difference:
    mov     eax, esi
    sub     eax, edi
    ret
