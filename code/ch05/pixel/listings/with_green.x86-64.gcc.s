# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pixel.c
with_green:
    mov     eax, esi
    and     di, -2017
    sal     eax, 5
    and     ax, 2016
    or      eax, edi
    ret
