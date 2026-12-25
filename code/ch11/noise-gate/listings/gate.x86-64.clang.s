# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/gate.c
gate:
    test    rsi, rsi
    jle     .LBB0_17
    cmp     rsi, 4
    jae     .LBB0_3
    xor     eax, eax
    jmp     .LBB0_14
.LBB0_3:
    movabs  rax, 9223372036854775804
    and     rax, rsi
    movd    xmm0, edx
    pshufd  xmm0, xmm0, 0
    xor     ecx, ecx
    jmp     .LBB0_4
.LBB0_12:
    add     rcx, 4
    cmp     rax, rcx
    je      .LBB0_13
.LBB0_4:
    movdqu  xmm1, xmmword ptr [rdi + 4*rcx]
    movdqa  xmm2, xmm0
    pcmpgtd xmm2, xmm1
    movd    r8d, xmm2
    test    r8b, 1
    je      .LBB0_6
    movd    r8d, xmm1
    lea     r9d, [r8 + 3]
    test    r8d, r8d
    cmovns  r9d, r8d
    sar     r9d, 2
    mov     dword ptr [rdi + 4*rcx], r9d
.LBB0_6:
    pextrw  r8d, xmm2, 2
    test    r8b, 1
    je      .LBB0_8
    pshufd  xmm3, xmm1, 85
    movd    r8d, xmm3
    lea     r9d, [r8 + 3]
    test    r8d, r8d
    cmovns  r9d, r8d
    sar     r9d, 2
    mov     dword ptr [rdi + 4*rcx + 4], r9d
.LBB0_8:
    pextrw  r8d, xmm2, 4
    test    r8b, 1
    je      .LBB0_10
    pshufd  xmm3, xmm1, 238
    movd    r8d, xmm3
    lea     r9d, [r8 + 3]
    test    r8d, r8d
    cmovns  r9d, r8d
    sar     r9d, 2
    mov     dword ptr [rdi + 4*rcx + 8], r9d
.LBB0_10:
    pextrw  r8d, xmm2, 6
    test    r8b, 1
    je      .LBB0_12
    pshufd  xmm1, xmm1, 255
    movd    r8d, xmm1
    lea     r9d, [r8 + 3]
    test    r8d, r8d
    cmovns  r9d, r8d
    sar     r9d, 2
    mov     dword ptr [rdi + 4*rcx + 12], r9d
    jmp     .LBB0_12
.LBB0_13:
    cmp     rsi, rax
    je      .LBB0_17
.LBB0_14:
    mov     ecx, dword ptr [rdi + 4*rax]
    cmp     ecx, edx
    jge     .LBB0_16
    lea     r8d, [rcx + 3]
    test    ecx, ecx
    cmovns  r8d, ecx
    sar     r8d, 2
    mov     dword ptr [rdi + 4*rax], r8d
.LBB0_16:
    inc     rax
    jmp     .LBB0_13
.LBB0_17:
    ret
