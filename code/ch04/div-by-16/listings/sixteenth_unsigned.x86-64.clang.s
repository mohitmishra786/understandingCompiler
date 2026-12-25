# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pages.c
sixteenth_unsigned:
    mov     eax, edi
    shr     eax, 4
    ret
