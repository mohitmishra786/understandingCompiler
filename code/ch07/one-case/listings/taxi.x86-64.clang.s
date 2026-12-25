# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fare.c
taxi:
    lea     eax, [2*rdi + 4]
    ret
