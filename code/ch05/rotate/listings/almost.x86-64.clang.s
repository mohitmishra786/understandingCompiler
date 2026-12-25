# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/rotate.c
almost:
    mov     eax, edi
    shl     eax, 7
    shr     edi, 24
    or      eax, edi
    ret
