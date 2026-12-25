# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/keys.c
mix:
    test    rsi, rsi
    jle     .LBB0_1
    cmp     rsi, 8
    jae     .LBB0_5
    mov     eax, 1
    xor     ecx, ecx
    jmp     .LBB0_4
.LBB0_1:
    mov     eax, 1
    ret
.LBB0_5:
    movabs  rcx, 9223372036854775800
    and     rcx, rsi
    movdqa  xmm1, xmmword ptr [rip + .LCPI0_0]
    xor     eax, eax
    movdqa  xmm2, xmm1
    movdqa  xmm0, xmm1
.LBB0_6:
    movdqu  xmm3, xmmword ptr [rdi + 4*rax]
    movdqu  xmm4, xmmword ptr [rdi + 4*rax + 16]
    por     xmm3, xmm1
    por     xmm4, xmm1
    pshufd  xmm5, xmm3, 245
    pmuludq xmm3, xmm2
    pshufd  xmm2, xmm2, 245
    pshufd  xmm3, xmm3, 232
    pmuludq xmm2, xmm5
    pshufd  xmm5, xmm2, 232
    movdqa  xmm2, xmm3
    punpckldq xmm2, xmm5
    pshufd  xmm3, xmm4, 245
    pmuludq xmm4, xmm0
    pshufd  xmm0, xmm0, 245
    pshufd  xmm4, xmm4, 232
    pmuludq xmm0, xmm3
    pshufd  xmm3, xmm0, 232
    movdqa  xmm0, xmm4
    punpckldq xmm0, xmm3
    add     rax, 8
    cmp     rcx, rax
    jne     .LBB0_6
    pshufd  xmm1, xmm0, 245
    pmuludq xmm0, xmm2
    pshufd  xmm2, xmm2, 245
    pmuludq xmm2, xmm1
    movdqa  xmm1, xmm0
    punpckldq xmm1, xmm2
    punpckhdq xmm0, xmm2
    pmuludq xmm0, xmm1
    movd    edx, xmm0
    pshufd  xmm0, xmm2, 170
    pshufd  xmm1, xmm2, 160
    pmuludq xmm1, xmm0
    movd    eax, xmm1
    imul    eax, edx
    jmp     .LBB0_8
.LBB0_4:
    mov     edx, dword ptr [rdi + 4*rcx]
    or      edx, 1
    imul    eax, edx
    inc     rcx
.LBB0_8:
    cmp     rsi, rcx
    jne     .LBB0_4
    ret
.LCPI0_0:
    .long   1
    .long   1
    .long   1
    .long   1
