# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/parking.c
parking:
    lea     eax, [4*rdi - 60]
    ret
