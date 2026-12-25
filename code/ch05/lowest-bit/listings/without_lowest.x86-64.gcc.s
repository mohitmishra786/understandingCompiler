# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lowest.c
without_lowest:
    lea     eax, [rdi-1]
    and     eax, edi
    ret
