# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill_new:
    test    esi, esi
    jle     .L11
    mov     esi, esi
    xor     ecx, ecx
    lea     rax, [rsi+rsi*2]
    lea     rsi, [rdi+rax*4]
    xor     eax, eax
.L10:
    mov     edx, DWORD PTR [rdi]
    imul    edx, DWORD PTR [rdi+4]
    add     ecx, edx
    xor     edx, edx
    cmp     DWORD PTR [rdi+8], 2000
    setg    dl
    add     rdi, 12
    add     eax, edx
    cmp     rdi, rsi
    jne     .L10
    imul    eax, eax, 590
    add     eax, ecx
    ret
.L11:
    xor     eax, eax
    ret
