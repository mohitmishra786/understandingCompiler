# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/shipping.c
shipping:
    lea     eax, [rdi + 2*rdi]
    cmp     eax, 11
    mov     ecx, 10
    cmovge  ecx, eax
    test    esi, esi
    lea     eax, [rdi + 2*rdi + 15]
    cmove   eax, ecx
    ret
