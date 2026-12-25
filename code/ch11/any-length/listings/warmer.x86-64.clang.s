# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/warmer.c
warmer:
    test    rsi, rsi
    jle     .LBB0_7
    cmp     rsi, 4
    jae     .LBB0_4
    xor     eax, eax
    jmp     .LBB0_3
.LBB0_4:
    movabs  rax, 9223372036854775804
    and     rax, rsi
    movd    xmm0, edx
    pshufd  xmm0, xmm0, 0
    xor     ecx, ecx
.LBB0_5:
    movdqu  xmm1, xmmword ptr [rdi + 4*rcx]
    paddd   xmm1, xmm0
    movdqu  xmmword ptr [rdi + 4*rcx], xmm1
    add     rcx, 4
    cmp     rax, rcx
    jne     .LBB0_5
    jmp     .LBB0_6
.LBB0_3:
    add     dword ptr [rdi + 4*rax], edx
    inc     rax
.LBB0_6:
    cmp     rsi, rax
    jne     .LBB0_3
.LBB0_7:
    ret
