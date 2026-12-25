# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lowest.c
without_lowest:
    lea     eax, [rdi - 1]
    and     eax, edi
    ret
