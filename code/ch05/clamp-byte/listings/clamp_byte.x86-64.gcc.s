# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clamp.c
clamp_byte:
    xor     eax, eax
    test    edi, edi
    js      .L1
    cmp     edi, 255
    mov     eax, -1
    cmovle  eax, edi
.L1:
    ret
