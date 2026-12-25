# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parts.c
used:
    test    esi, esi
    jle     .L10
    mov     esi, esi
    xor     eax, eax
    lea     rcx, [rdi+rsi*4]
.L9:
    mov     esi, DWORD PTR [rdi]
    xor     edx, edx
    test    esi, esi
    setg    dl
    add     rdi, 4
    add     eax, edx
    cmp     rdi, rcx
    jne     .L9
    ret
.L10:
    xor     eax, eax
    ret
