# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clamp.c
clamp_with_bits:
    mov     eax, edi
    not     eax
    sar     eax, 31
    cmp     edi, 256
    cmovb   eax, edi
    ret
