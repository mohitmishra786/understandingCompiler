# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/phases.c
count_above:
    test    rsi, rsi
    jle     .LBB1_1
    cmp     rsi, 4
    jae     .LBB1_5
    xor     ecx, ecx
    xor     eax, eax
    jmp     .LBB1_4
.LBB1_1:
    xor     eax, eax
    ret
.LBB1_5:
    movabs  rcx, 9223372036854775804
    and     rcx, rsi
    movd    xmm0, edx
    pshufd  xmm1, xmm0, 0
    pxor    xmm0, xmm0
    xor     eax, eax
    movdqa  xmm3, xmmword ptr [rip + .LCPI1_0]
    pxor    xmm2, xmm2
.LBB1_6:
    movq    xmm4, qword ptr [rdi + 4*rax]
    movq    xmm5, qword ptr [rdi + 4*rax + 8]
    pcmpgtd xmm4, xmm1
    pshufd  xmm4, xmm4, 212
    pand    xmm4, xmm3
    paddq   xmm2, xmm4
    pcmpgtd xmm5, xmm1
    pshufd  xmm4, xmm5, 212
    pand    xmm4, xmm3
    paddq   xmm0, xmm4
    add     rax, 4
    cmp     rcx, rax
    jne     .LBB1_6
    paddq   xmm0, xmm2
    pshufd  xmm1, xmm0, 238
    paddq   xmm1, xmm0
    movq    rax, xmm1
    jmp     .LBB1_8
.LBB1_4:
    xor     r8d, r8d
    cmp     dword ptr [rdi + 4*rcx], edx
    setg    r8b
    add     rax, r8
    inc     rcx
.LBB1_8:
    cmp     rsi, rcx
    jne     .LBB1_4
    ret
.LCPI1_0:
    .quad   1
    .quad   1
