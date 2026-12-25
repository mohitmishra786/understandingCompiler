# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pages.c
shifted:
    mov     eax, edi
    sar     eax, 4
    ret
