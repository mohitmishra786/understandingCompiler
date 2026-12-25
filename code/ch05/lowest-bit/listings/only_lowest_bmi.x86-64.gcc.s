# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -mbmi -S -masm=intel c/lowest.c
only_lowest:
    blsi    eax, edi
    ret
