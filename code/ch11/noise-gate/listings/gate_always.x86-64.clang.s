# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/gate.c
gate_always:
    test    rsi, rsi
    jle     .LBB1_9
    cmp     rsi, 4
    jae     .LBB1_3
    xor     eax, eax
    jmp     .LBB1_6
.LBB1_3:
    movabs  rax, 9223372036854775804
    and     rax, rsi
    movd    xmm0, edx
    pshufd  xmm0, xmm0, 0
    xor     ecx, ecx
.LBB1_4:
    movdqu  xmm1, xmmword ptr [rdi + 4*rcx]
    movdqa  xmm2, xmm0
    pcmpgtd xmm2, xmm1
    movdqa  xmm3, xmm1
    psrad   xmm3, 31
    psrld   xmm3, 30
    paddd   xmm3, xmm1
    psrad   xmm3, 2
    pand    xmm3, xmm2
    pandn   xmm2, xmm1
    por     xmm2, xmm3
    movdqu  xmmword ptr [rdi + 4*rcx], xmm2
    add     rcx, 4
    cmp     rax, rcx
    jne     .LBB1_4
.LBB1_5:
    cmp     rsi, rax
    je      .LBB1_9
.LBB1_6:
    mov     ecx, dword ptr [rdi + 4*rax]
    cmp     ecx, edx
    jge     .LBB1_8
    lea     r8d, [rcx + 3]
    test    ecx, ecx
    cmovns  r8d, ecx
    sar     r8d, 2
    mov     ecx, r8d
.LBB1_8:
    mov     dword ptr [rdi + 4*rax], ecx
    inc     rax
    jmp     .LBB1_5
.LBB1_9:
    ret
