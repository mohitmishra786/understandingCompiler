# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/loops.c
scale_all:
    test    rsi, rsi
    jle     .LBB1_3
    xor     eax, eax
.LBB1_2:
    movss   xmm1, dword ptr [rdi + 4*rax]
    mulss   xmm1, xmm0
    movss   dword ptr [rdi + 4*rax], xmm1
    inc     rax
    cmp     rsi, rax
    jne     .LBB1_2
.LBB1_3:
    ret
