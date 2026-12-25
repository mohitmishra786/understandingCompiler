# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/past.c
fill_past:
    test    rsi, rsi
    jle     .LBB3_6
    movd    xmm0, edx
    pshufd  xmm0, xmm0, 0
    lea     rcx, [rsi - 1]
    shr     rcx, 2
    inc     rcx
    mov     eax, ecx
    and     eax, 7
    cmp     rsi, 29
    jae     .LBB3_7
    xor     edx, edx
    jmp     .LBB3_4
.LBB3_7:
    and     rcx, -8
    xor     edx, edx
.LBB3_8:
    movntdq xmmword ptr [rdi + 4*rdx], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 16], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 32], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 48], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 64], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 80], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 96], xmm0
    movntdq xmmword ptr [rdi + 4*rdx + 112], xmm0
    add     rdx, 32
    add     rcx, -8
    jne     .LBB3_8
    test    rax, rax
    je      .LBB3_6
.LBB3_4:
    lea     rcx, [rdi + 4*rdx]
    shl     eax, 4
    xor     edx, edx
.LBB3_5:
    movntdq xmmword ptr [rcx + rdx], xmm0
    add     rdx, 16
    cmp     rax, rdx
    jne     .LBB3_5
.LBB3_6:
    sfence
    ret
