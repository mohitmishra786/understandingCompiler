# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
smaller:
    mov     eax, esi
    cmp     edi, esi
    cmovl   eax, edi
    ret
