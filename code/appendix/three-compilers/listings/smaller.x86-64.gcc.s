# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
smaller:
    cmp     esi, edi
    mov     eax, edi
    cmovle  eax, esi
    ret
