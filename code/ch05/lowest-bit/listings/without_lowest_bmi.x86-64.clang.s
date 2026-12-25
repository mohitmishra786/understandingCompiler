# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -mbmi -S -masm=intel c/lowest.c
without_lowest:
    blsr    eax, edi
    ret
