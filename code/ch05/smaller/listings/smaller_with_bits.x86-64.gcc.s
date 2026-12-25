# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/smaller.c
smaller_with_bits:
    cmp     edi, esi
    mov     eax, esi
    cmovle  eax, edi
    ret
