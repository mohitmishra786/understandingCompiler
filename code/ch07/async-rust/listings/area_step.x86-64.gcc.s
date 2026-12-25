# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/by_hand.c
area_step:
    mov     eax, DWORD PTR [rdi]
    test    eax, eax
    je      .L2
    cmp     eax, 1
    jne     .L11
    movzx   eax, BYTE PTR [rsi]
    test    al, al
    je      .L1
    mov     edx, DWORD PTR [rsi+4]
    mov     BYTE PTR [rsi], 0
    mov     DWORD PTR [rdi], 2
    mov     DWORD PTR [rdi+8], edx
    imul    edx, DWORD PTR [rdi+4]
    mov     DWORD PTR [rdi+12], edx
.L1:
    ret
.L11:
    mov     eax, 1
    ret
.L2:
    movzx   eax, BYTE PTR [rsi]
    test    al, al
    je      .L1
    mov     eax, DWORD PTR [rsi+4]
    mov     BYTE PTR [rsi], 0
    mov     DWORD PTR [rdi], 1
    mov     DWORD PTR [rdi+4], eax
    xor     eax, eax
    ret
