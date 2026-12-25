# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    test    esi, esi
    jle     .L5
    mov     esi, esi
    xor     edx, edx
    lea     rax, [rsi+rsi*2]
    lea     rsi, [rdi+rax*4]
.L4:
    mov     eax, DWORD PTR [rdi]
    imul    eax, DWORD PTR [rdi+4]
    cmp     DWORD PTR [rdi+8], 2000
    lea     ecx, [rax+590]
    cmovg   eax, ecx
    add     rdi, 12
    add     edx, eax
    cmp     rsi, rdi
    jne     .L4
    mov     eax, edx
    ret
.L5:
    xor     edx, edx
    mov     eax, edx
    ret
