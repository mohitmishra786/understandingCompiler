# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swap.c
swapped_difference:
    mov     eax, esi
    sub     eax, edi
    ret
