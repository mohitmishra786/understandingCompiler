# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/step.c
largest_step:
    xor     eax, eax
    cmp     rsi, 2
    jl      .LBB0_7
    cmp     rsi, 9
    jae     .LBB0_3
    mov     ecx, 1
    xor     eax, eax
    jmp     .LBB0_6
.LBB0_3:
    lea     rdx, [rsi - 1]
    mov     r8, rdx
    and     r8, -8
    lea     rcx, [r8 + 1]
    pxor    xmm0, xmm0
    xor     eax, eax
    pxor    xmm1, xmm1
.LBB0_4:
    movdqu  xmm2, xmmword ptr [rdi + 4*rax]
    movdqu  xmm3, xmmword ptr [rdi + 4*rax + 4]
    psubd   xmm3, xmm2
    movdqu  xmm2, xmmword ptr [rdi + 4*rax + 16]
    movdqu  xmm4, xmmword ptr [rdi + 4*rax + 20]
    psubd   xmm4, xmm2
    movdqa  xmm2, xmm3
    pcmpgtd xmm2, xmm0
    pand    xmm3, xmm2
    pandn   xmm2, xmm0
    movdqa  xmm0, xmm2
    por     xmm0, xmm3
    movdqa  xmm2, xmm4
    pcmpgtd xmm2, xmm1
    pand    xmm4, xmm2
    pandn   xmm2, xmm1
    movdqa  xmm1, xmm2
    por     xmm1, xmm4
    add     rax, 8
    cmp     r8, rax
    jne     .LBB0_4
    movdqa  xmm2, xmm0
    pcmpgtd xmm2, xmm1
    pand    xmm0, xmm2
    pandn   xmm2, xmm1
    por     xmm2, xmm0
    pshufd  xmm0, xmm2, 238
    movdqa  xmm1, xmm2
    pcmpgtd xmm1, xmm0
    pand    xmm2, xmm1
    pandn   xmm1, xmm0
    por     xmm1, xmm2
    movd    r9d, xmm1
    pshufd  xmm0, xmm1, 85
    movd    eax, xmm0
    cmp     r9d, eax
    cmovg   eax, r9d
    cmp     rdx, r8
    je      .LBB0_7
.LBB0_6:
    mov     edx, eax
    mov     eax, dword ptr [rdi + 4*rcx]
    sub     eax, dword ptr [rdi + 4*rcx - 4]
    cmp     eax, edx
    cmovle  eax, edx
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_6
.LBB0_7:
    ret
