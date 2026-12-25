# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/sunny.c
sunny:
    test    esi, esi
    jle     .L5
    mov     esi, esi
    xor     edx, edx
    xor     ecx, ecx
    lea     rsi, [rdi+rsi*4]
.L4:
    mov     eax, DWORD PTR [rdi]
    cmp     eax, 61
    cmovl   eax, ecx
    add     rdi, 4
    add     edx, eax
    cmp     rsi, rdi
    jne     .L4
    mov     eax, edx
    ret
.L5:
    xor     edx, edx
    mov     eax, edx
    ret
