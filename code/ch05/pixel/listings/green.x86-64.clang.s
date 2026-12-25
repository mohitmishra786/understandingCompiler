# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pixel.c
green:
    mov     eax, edi
    shr     eax, 5
    and     eax, 63
    ret
