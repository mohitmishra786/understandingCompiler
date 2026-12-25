# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-slp-vectorize -fno-unroll-loops -S \
#   -masm=intel c/chains.c
four_chains:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    test    rsi, rsi
    jle     .LBB0_4
    xor     eax, eax
    movaps  xmm1, xmm0
    movaps  xmm2, xmm0
    movaps  xmm3, xmm0
.LBB0_2:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    mulss   xmm3, dword ptr [rdi + 4*rax + 4]
    mulss   xmm2, dword ptr [rdi + 4*rax + 8]
    mulss   xmm1, dword ptr [rdi + 4*rax + 12]
    add     rax, 4
    cmp     rax, rsi
    jl      .LBB0_2
    mulss   xmm0, xmm3
    mulss   xmm0, xmm2
    mulss   xmm0, xmm1
.LBB0_4:
    ret
.LCPI0_0:
    .long   0x3f800000
