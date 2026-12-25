# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parts.c
used_checked:
    cmp     esi, 4
    jg      .L15
    test    esi, esi
    jle     .L16
    mov     esi, esi
    xor     eax, eax
    lea     rcx, [rdi+rsi*4]
.L14:
    mov     esi, DWORD PTR [rdi]
    xor     edx, edx
    test    esi, esi
    setg    dl
    add     rdi, 4
    add     eax, edx
    cmp     rdi, rcx
    jne     .L14
    ret
.L16:
    xor     eax, eax
    ret
.L15:
    mov     eax, -1
    ret
