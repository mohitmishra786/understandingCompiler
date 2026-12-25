# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel mystery.c
mystery:
    test    rsi, rsi
    je      .L5
    lea     rsi, [rdi+rsi*4]
    xor     edx, edx
.L4:
    mov     eax, DWORD PTR [rdi]
    xor     ecx, ecx
    test    eax, eax
    cmovg   eax, ecx
    add     rdi, 4
    sub     edx, eax
    cmp     rdi, rsi
    jne     .L4
    mov     eax, edx
    ret
.L5:
    xor     edx, edx
    mov     eax, edx
    ret
