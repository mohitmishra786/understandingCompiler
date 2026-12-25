# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/keys.c
mix:
    test    rsi, rsi
    jle     .L6
    lea     rax, [rsi-1]
    cmp     rax, 20
    jbe     .L7
    mov     rax, rsi
    pcmpeqd xmm1, xmm1
    mov     rdx, rdi
    shr     rax, 2
    psrld   xmm1, 31
    mov     rcx, rax
    movdqa  xmm3, xmm1
    sal     rcx, 4
    add     rcx, rdi
.L4:
    movdqu  xmm0, XMMWORD PTR [rdx]
    add     rdx, 16
    por     xmm0, xmm3
    movdqa  xmm2, xmm0
    psrlq   xmm0, 32
    pmuludq xmm2, xmm1
    psrlq   xmm1, 32
    pmuludq xmm0, xmm1
    pshufd  xmm1, xmm2, 8
    pshufd  xmm0, xmm0, 8
    punpckldq xmm1, xmm0
    cmp     rdx, rcx
    jne     .L4
    movdqa  xmm0, xmm1
    sal     rax, 2
    psrldq  xmm0, 8
    movdqa  xmm2, xmm0
    psrlq   xmm0, 32
    pmuludq xmm2, xmm1
    psrlq   xmm1, 32
    pmuludq xmm0, xmm1
    pshufd  xmm1, xmm2, 8
    pshufd  xmm0, xmm0, 8
    punpckldq xmm1, xmm0
    movdqa  xmm0, xmm1
    psrldq  xmm0, 4
    pmuludq xmm0, xmm1
    movd    ecx, xmm0
    cmp     rsi, rax
    je      .L1
.L5:
    mov     edx, DWORD PTR [rdi+rax*4]
    add     rax, 1
    or      edx, 1
    imul    ecx, edx
    cmp     rsi, rax
    jg      .L5
.L1:
    mov     eax, ecx
    ret
.L6:
    mov     ecx, 1
    mov     eax, ecx
    ret
.L7:
    xor     eax, eax
    mov     ecx, 1
    jmp     .L5
