# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel water.c
water:
    mov     ecx, 10
    sub     ecx, edi
    xor     eax, eax
    test    ecx, ecx
    cmovg   eax, ecx
    add     eax, eax
    ret
