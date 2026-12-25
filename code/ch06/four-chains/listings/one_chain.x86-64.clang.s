# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-slp-vectorize -fno-unroll-loops -S \
#   -masm=intel c/chains.c
one_chain:
    movss   xmm0, dword ptr [rip + .LCPI1_0]
    test    rsi, rsi
    jle     .LBB1_3
    xor     eax, eax
.LBB1_2:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    mulss   xmm0, dword ptr [rdi + 4*rax + 4]
    mulss   xmm0, dword ptr [rdi + 4*rax + 8]
    mulss   xmm0, dword ptr [rdi + 4*rax + 12]
    add     rax, 4
    cmp     rax, rsi
    jl      .LBB1_2
.LBB1_3:
    ret
.LCPI1_0:
    .long   0x3f800000
