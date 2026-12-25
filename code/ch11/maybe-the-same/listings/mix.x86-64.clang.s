# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/mix.c
mix:
    test    rcx, rcx
    jle     .LBB0_14
    cmp     rcx, 4
    jb      .LBB0_2
    mov     rax, rsi
    sub     rax, rdi
    cmp     rax, -31
    setae   al
    mov     r8, rdx
    sub     r8, rdi
    cmp     r8, -31
    setae   r8b
    or      r8b, al
    je      .LBB0_5
.LBB0_2:
    xor     eax, eax
    jmp     .LBB0_3
.LBB0_5:
    movabs  r8, 9223372036854775792
    cmp     rcx, 16
    jae     .LBB0_7
    xor     eax, eax
    jmp     .LBB0_11
.LBB0_7:
    mov     rax, rcx
    and     rax, r8
    xor     r9d, r9d
.LBB0_8:
    movdqu  xmm0, xmmword ptr [rsi + r9]
    movdqu  xmm1, xmmword ptr [rdx + r9]
    pavgb   xmm1, xmm0
    movdqu  xmmword ptr [rdi + r9], xmm1
    add     r9, 16
    cmp     rax, r9
    jne     .LBB0_8
    cmp     rcx, rax
    je      .LBB0_14
    test    cl, 12
    je      .LBB0_3
.LBB0_11:
    mov     r9, rax
    add     r8, 12
    mov     rax, r8
    and     rax, rcx
.LBB0_12:
    movd    xmm0, dword ptr [rsi + r9]
    movd    xmm1, dword ptr [rdx + r9]
    pavgb   xmm1, xmm0
    movd    dword ptr [rdi + r9], xmm1
    add     r9, 4
    cmp     rax, r9
    jne     .LBB0_12
    jmp     .LBB0_13
.LBB0_3:
    movzx   r8d, byte ptr [rsi + rax]
    movzx   r9d, byte ptr [rdx + rax]
    add     r8d, r9d
    inc     r8d
    shr     r8d
    mov     byte ptr [rdi + rax], r8b
    inc     rax
.LBB0_13:
    cmp     rcx, rax
    jne     .LBB0_3
.LBB0_14:
    ret
