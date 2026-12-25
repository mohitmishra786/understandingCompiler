# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clip.c
clip:
    cmp     edi, 100
    mov     eax, 100
    cmovl   eax, edi
    ret
