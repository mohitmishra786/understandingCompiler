# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/less.c
less_unsigned:
    xor     eax, eax
    cmp     edi, esi
    setb    al
    ret
