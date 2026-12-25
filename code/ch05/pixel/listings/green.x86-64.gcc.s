# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pixel.c
green:
    mov     eax, edi
    shr     ax, 5
    and     eax, 63
    ret
