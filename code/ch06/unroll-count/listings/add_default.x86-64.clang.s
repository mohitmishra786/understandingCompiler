# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize -S -masm=intel \
#   c/add.c
add:
    test    rcx, rcx
    jle     .LBB0_6
    mov     eax, ecx
    and     eax, 3
    cmp     rcx, 4
    jae     .LBB0_7
    xor     r8d, r8d
    jmp     .LBB0_4
.LBB0_7:
    movabs  r8, 9223372036854775804
    and     rcx, r8
    xor     r8d, r8d
.LBB0_8:
    movss   xmm0, dword ptr [rsi + 4*r8]
    addss   xmm0, dword ptr [rdx + 4*r8]
    movss   dword ptr [rdi + 4*r8], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 4]
    addss   xmm0, dword ptr [rdx + 4*r8 + 4]
    movss   dword ptr [rdi + 4*r8 + 4], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 8]
    addss   xmm0, dword ptr [rdx + 4*r8 + 8]
    movss   dword ptr [rdi + 4*r8 + 8], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 12]
    addss   xmm0, dword ptr [rdx + 4*r8 + 12]
    movss   dword ptr [rdi + 4*r8 + 12], xmm0
    add     r8, 4
    cmp     rcx, r8
    jne     .LBB0_8
    test    rax, rax
    je      .LBB0_6
.LBB0_4:
    lea     rcx, [rdi + 4*r8]
    lea     rdx, [rdx + 4*r8]
    lea     rsi, [rsi + 4*r8]
    xor     edi, edi
.LBB0_5:
    movss   xmm0, dword ptr [rsi + 4*rdi]
    addss   xmm0, dword ptr [rdx + 4*rdi]
    movss   dword ptr [rcx + 4*rdi], xmm0
    inc     rdi
    cmp     rax, rdi
    jne     .LBB0_5
.LBB0_6:
    ret
