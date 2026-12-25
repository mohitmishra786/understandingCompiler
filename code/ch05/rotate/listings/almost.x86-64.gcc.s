# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/rotate.c
almost:
    mov     eax, edi
    shr     edi, 24
    sal     eax, 7
    or      eax, edi
    ret
