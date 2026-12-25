# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
digit_sum:
    cmp     edi, 9
    jle     .L33
    xor     esi, esi
    mov     r8d, 3435973837
.L32:
    mov     edx, edi
    imul    rdx, r8
    shr     rdx, 35
    lea     ecx, [rdx+rdx*4]
    mov     eax, edx
    mov     edx, edi
    add     ecx, ecx
    sub     edx, ecx
    mov     ecx, edi
    mov     edi, eax
    add     esi, edx
    cmp     ecx, 99
    jg      .L32
    lea     eax, [rax+rsi]
    ret
.L33:
    mov     eax, edi
    ret
