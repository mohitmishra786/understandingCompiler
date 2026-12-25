# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/kept.c
used:
    test    edi, edi
    jle     .L3
    xor     eax, eax
    mov     edx, 6
    test    dil, 1
    je      .L5
    mov     eax, 1
    cmp     edi, 1
    je      .L12
.L5:
    add     eax, 2
    cmp     edi, eax
    jne     .L5
.L3:
    ret
.L12:
    ret
