# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/negate.c
flip_and_add:
    mov     eax, edi
    neg     eax
    ret
