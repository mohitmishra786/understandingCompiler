# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/mask.c
choose:
    lea     eax, [rdi - 1]
    mov     ecx, edi
    neg     ecx
    and     ecx, esi
    and     eax, edx
    or      eax, ecx
    ret
