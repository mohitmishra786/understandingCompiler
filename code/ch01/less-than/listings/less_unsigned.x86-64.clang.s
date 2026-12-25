# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/less.c
less_unsigned:
    xor     eax, eax
    cmp     edi, esi
    setb    al
    ret
