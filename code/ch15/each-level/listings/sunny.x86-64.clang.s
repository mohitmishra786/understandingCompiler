# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/sunny.c
sunny:
    test    esi, esi
    jle     .LBB0_1
    mov     ecx, esi
    xor     edx, edx
    cmp     esi, 8
    jae     .LBB0_4
    xor     esi, esi
    xor     eax, eax
    jmp     .LBB0_7
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_4:
    mov     esi, ecx
    and     esi, 2147483640
    mov     eax, ecx
    shr     eax, 3
    and     eax, 268435455
    shl     rax, 5
    pxor    xmm0, xmm0
    xor     r8d, r8d
    movdqa  xmm2, xmmword ptr [rip + .LCPI0_0]
    pxor    xmm1, xmm1
.LBB0_5:
    movdqu  xmm3, xmmword ptr [rdi + r8]
    movdqu  xmm4, xmmword ptr [rdi + r8 + 16]
    movdqa  xmm5, xmm3
    pcmpgtd xmm5, xmm2
    movdqa  xmm6, xmm4
    pcmpgtd xmm6, xmm2
    pand    xmm5, xmm3
    paddd   xmm1, xmm5
    pand    xmm6, xmm4
    paddd   xmm0, xmm6
    add     r8, 32
    cmp     rax, r8
    jne     .LBB0_5
    paddd   xmm0, xmm1
    pshufd  xmm1, xmm0, 238
    paddd   xmm1, xmm0
    pshufd  xmm0, xmm1, 85
    paddd   xmm0, xmm1
    movd    eax, xmm0
    cmp     esi, ecx
    je      .LBB0_8
.LBB0_7:
    mov     r8d, dword ptr [rdi + 4*rsi]
    cmp     r8d, 61
    cmovl   r8d, edx
    add     eax, r8d
    inc     rsi
    cmp     rcx, rsi
    jne     .LBB0_7
.LBB0_8:
    ret
.LCPI0_0:
    .long   60
    .long   60
    .long   60
    .long   60
