# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pages.c
pages:
    cmp     edi, 1
    sbb     eax, eax
    and     eax, -10
    add     eax, 30
    ret
