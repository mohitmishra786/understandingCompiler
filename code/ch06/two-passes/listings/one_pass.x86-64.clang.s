# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/passes.c
one_pass:
    test    rcx, rcx
    jle     .LBB1_3
    xor     eax, eax
.LBB1_2:
    movss   xmm0, dword ptr [rdx + 4*rax]
    movaps  xmm1, xmm0
    addss   xmm1, xmm0
    movss   dword ptr [rdi + 4*rax], xmm1
    addss   xmm1, xmm0
    movss   dword ptr [rsi + 4*rax], xmm1
    inc     rax
    cmp     rcx, rax
    jne     .LBB1_2
.LBB1_3:
    ret
