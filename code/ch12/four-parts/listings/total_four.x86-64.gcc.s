# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/parts.c
total:
    test    esi, esi
    jle     .L3
    mov     eax, DWORD PTR [rdi]
    cmp     esi, 1
    je      .L1
    add     eax, DWORD PTR [rdi+4]
    cmp     esi, 2
    je      .L1
    add     eax, DWORD PTR [rdi+8]
    cmp     esi, 3
    je      .L1
    add     eax, DWORD PTR [rdi+12]
    ret
.L3:
    xor     eax, eax
.L1:
    ret
