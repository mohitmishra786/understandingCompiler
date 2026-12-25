# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/passes.c
two_passes:
    test    rcx, rcx
    jle     .LBB0_5
    xor     eax, eax
.LBB0_2:
    movss   xmm0, dword ptr [rdx + 4*rax]
    addss   xmm0, xmm0
    movss   dword ptr [rdi + 4*rax], xmm0
    inc     rax
    cmp     rcx, rax
    jne     .LBB0_2
    xor     eax, eax
.LBB0_4:
    movss   xmm0, dword ptr [rdx + 4*rax]
    addss   xmm0, dword ptr [rdi + 4*rax]
    movss   dword ptr [rsi + 4*rax], xmm0
    inc     rax
    cmp     rcx, rax
    jne     .LBB0_4
.LBB0_5:
    ret
