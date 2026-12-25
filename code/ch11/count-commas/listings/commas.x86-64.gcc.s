# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/count.c
commas:
    test    rsi, rsi
    jle     .L6
    lea     rax, [rsi-1]
    cmp     rax, 14
    jbe     .L7
    pxor    xmm2, xmm2
    mov     rdx, rsi
    mov     r8d, 741092396
    mov     rax, rdi
    pcmpeqd xmm0, xmm0
    movdqa  xmm6, xmm2
    movdqa  xmm4, xmm2
    and     rdx, -16
    movd    xmm5, r8d
    lea     rcx, [rdi+rdx]
    movdqa  xmm10, xmm2
    psubb   xmm6, xmm0
    movdqa  xmm3, xmm2
    pshufd  xmm5, xmm5, 0
.L4:
    movdqu  xmm1, XMMWORD PTR [rax]
    add     rax, 16
    pcmpeqb xmm1, xmm5
    pand    xmm1, xmm6
    movdqa  xmm7, xmm1
    punpckhbw xmm1, xmm4
    punpcklbw xmm7, xmm4
    movdqa  xmm8, xmm1
    punpckhwd xmm1, xmm3
    movdqa  xmm9, xmm7
    punpckhwd xmm7, xmm3
    punpcklwd xmm8, xmm3
    punpcklwd xmm9, xmm3
    movdqa  xmm0, xmm9
    punpckhdq xmm9, xmm2
    punpckldq xmm0, xmm2
    paddq   xmm0, xmm10
    paddq   xmm0, xmm9
    movdqa  xmm9, xmm7
    punpckhdq xmm7, xmm2
    punpckldq xmm9, xmm2
    paddq   xmm0, xmm9
    paddq   xmm0, xmm7
    movdqa  xmm7, xmm8
    punpckldq xmm7, xmm2
    paddq   xmm0, xmm7
    movdqa  xmm7, xmm8
    punpckhdq xmm7, xmm2
    paddq   xmm0, xmm7
    movdqa  xmm7, xmm1
    punpckhdq xmm1, xmm2
    punpckldq xmm7, xmm2
    paddq   xmm0, xmm7
    paddq   xmm0, xmm1
    movdqa  xmm10, xmm0
    cmp     rax, rcx
    jne     .L4
    psrldq  xmm0, 8
    paddq   xmm10, xmm0
    movq    rax, xmm10
    cmp     rdx, rsi
    je      .L1
.L5:
    xor     ecx, ecx
    cmp     BYTE PTR [rdi+rdx], 44
    sete    cl
    add     rdx, 1
    add     rax, rcx
    cmp     rsi, rdx
    jg      .L5
    ret
.L6:
    xor     eax, eax
.L1:
    ret
.L7:
    xor     edx, edx
    xor     eax, eax
    jmp     .L5
