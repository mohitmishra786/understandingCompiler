# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/until_one.c
until_one:
    mov     eax, 1
    ret
