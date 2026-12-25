# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/digits.c
digit_sum_from:
    mov     r8d, 3435973837
    cmp     edi, 9
    jbe     .L11
.L10:
    mov     edx, edi
    mov     ecx, edi
    imul    rdx, r8
    shr     rdx, 35
    lea     eax, [rdx+rdx*4]
    add     eax, eax
    sub     ecx, eax
    add     esi, ecx
    cmp     edi, 99
    mov     edi, edx
    ja      .L10
.L11:
    lea     eax, [rdi+rsi]
    ret
