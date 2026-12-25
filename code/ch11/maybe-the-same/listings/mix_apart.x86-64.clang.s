# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/mix.c
mix_apart:
    test    rcx, rcx
    jle     .LBB1_13
    cmp     rcx, 4
    jae     .LBB1_4
    xor     eax, eax
    jmp     .LBB1_3
.LBB1_4:
    movabs  r8, 9223372036854775792
    cmp     rcx, 16
    jae     .LBB1_6
    xor     eax, eax
    jmp     .LBB1_10
.LBB1_6:
    mov     rax, rcx
    and     rax, r8
    xor     r9d, r9d
.LBB1_7:
    movdqu  xmm0, xmmword ptr [rsi + r9]
    movdqu  xmm1, xmmword ptr [rdx + r9]
    pavgb   xmm1, xmm0
    movdqu  xmmword ptr [rdi + r9], xmm1
    add     r9, 16
    cmp     rax, r9
    jne     .LBB1_7
    cmp     rcx, rax
    je      .LBB1_13
    test    cl, 12
    je      .LBB1_3
.LBB1_10:
    mov     r9, rax
    add     r8, 12
    mov     rax, r8
    and     rax, rcx
.LBB1_11:
    movd    xmm0, dword ptr [rsi + r9]
    movd    xmm1, dword ptr [rdx + r9]
    pavgb   xmm1, xmm0
    movd    dword ptr [rdi + r9], xmm1
    add     r9, 4
    cmp     rax, r9
    jne     .LBB1_11
    jmp     .LBB1_12
.LBB1_3:
    movzx   r8d, byte ptr [rsi + rax]
    movzx   r9d, byte ptr [rdx + rax]
    add     r8d, r9d
    inc     r8d
    shr     r8d
    mov     byte ptr [rdi + rax], r8b
    inc     rax
.LBB1_12:
    cmp     rcx, rax
    jne     .LBB1_3
.LBB1_13:
    ret
