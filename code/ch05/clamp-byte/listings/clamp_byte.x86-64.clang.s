# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clamp.c
clamp_byte:
    xor     ecx, ecx
    test    edi, edi
    cmovg   ecx, edi
    cmp     ecx, 255
    mov     eax, 255
    cmovl   eax, ecx
    ret
