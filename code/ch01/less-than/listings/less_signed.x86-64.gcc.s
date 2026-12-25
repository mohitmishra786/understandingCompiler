# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/less.c
less_signed:
    xor     eax, eax
    cmp     edi, esi
    setl    al
    ret
