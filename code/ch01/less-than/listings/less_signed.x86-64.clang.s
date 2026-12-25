# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/less.c
less_signed:
    xor     eax, eax
    cmp     edi, esi
    setl    al
    ret
