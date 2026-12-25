# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pages.c
sixteenth_unsigned:
    mov     eax, edi
    shr     eax, 4
    ret
