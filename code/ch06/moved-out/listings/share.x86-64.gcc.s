# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/fade.c
share:
    mov     r8d, edx
    test    rsi, rsi
    jle     .L6
    lea     r9, [rdi+rsi*4]
.L9:
    mov     esi, DWORD PTR [rdi]
    test    esi, esi
    je      .L8
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    add     eax, esi
    mov     DWORD PTR [rdi], eax
.L8:
    add     rdi, 4
    cmp     rdi, r9
    jne     .L9
.L6:
    ret
