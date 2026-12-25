# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lowest.c
only_lowest:
    mov     eax, edi
    neg     eax
    and     eax, edi
    ret
