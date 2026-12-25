# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel three.c
third:
    mov     edx, edi
    mov     eax, esi
    sub     edx, esi
    sub     eax, edi
    cmp     edi, esi
    cmovg   eax, edx
    ret
