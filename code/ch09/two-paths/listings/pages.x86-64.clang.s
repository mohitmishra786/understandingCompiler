# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pages.c
pages:
    test    edi, edi
    mov     ecx, 20
    mov     eax, 30
    cmove   eax, ecx
    ret
