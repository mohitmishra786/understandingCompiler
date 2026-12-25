# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/overlapped.c
line:
    test    rdx, rdx
    jle     .LBB0_3
    xor     eax, eax
    movss   xmm1, dword ptr [rip + .LCPI0_0]
.LBB0_2:
    movss   xmm2, dword ptr [rsi + 4*rax]
    mulss   xmm2, xmm0
    addss   xmm2, xmm1
    movss   dword ptr [rdi + 4*rax], xmm2
    inc     rax
    cmp     rdx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x3f800000
