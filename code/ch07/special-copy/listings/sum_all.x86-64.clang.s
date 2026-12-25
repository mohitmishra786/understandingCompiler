# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/scan.c
sum_all:
    mov     edx, 1
    jmp     sum_steps
