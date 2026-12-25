# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/count.c
commas:
    test    rsi, rsi
    jle     .LBB0_1
    cmp     rsi, 1
    jne     .LBB0_5
    xor     ecx, ecx
    xor     eax, eax
    jmp     .LBB0_4
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_5:
    movabs  rcx, 9223372036854775806
    and     rcx, rsi
    pxor    xmm0, xmm0
    xor     eax, eax
    movdqa  xmm1, xmmword ptr [rip + .LCPI0_0]
    movdqa  xmm2, xmmword ptr [rip + .LCPI0_1]
.LBB0_6:
    movzx   edx, word ptr [rdi + rax]
    movd    xmm3, edx
    pcmpeqb xmm3, xmm1
    punpcklbw xmm3, xmm3
    punpcklwd xmm3, xmm3
    pshufd  xmm3, xmm3, 212
    pand    xmm3, xmm2
    paddq   xmm0, xmm3
    add     rax, 2
    cmp     rcx, rax
    jne     .LBB0_6
    pshufd  xmm1, xmm0, 238
    paddq   xmm1, xmm0
    movq    rax, xmm1
    jmp     .LBB0_8
.LBB0_4:
    xor     edx, edx
    cmp     byte ptr [rdi + rcx], 44
    sete    dl
    add     rax, rdx
    inc     rcx
.LBB0_8:
    cmp     rsi, rcx
    jne     .LBB0_4
    ret
.LCPI0_0:
    .byte   44
    .byte   44
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
.LCPI0_1:
    .quad   1
    .quad   1
