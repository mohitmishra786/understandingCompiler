# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/bodies.c
energy:
    xorps   xmm0, xmm0
    test    rdx, rdx
    jle     .LBB0_4
    xor     eax, eax
.LBB0_2:
    movsxd  rcx, dword ptr [rsi + 4*rax]
    shl     rcx, 5
    movss   xmm1, dword ptr [rdi + rcx + 16]
    movss   xmm2, dword ptr [rdi + rcx + 20]
    mulss   xmm2, xmm2
    mulss   xmm1, xmm1
    addss   xmm1, xmm2
    movss   xmm2, dword ptr [rdi + rcx + 24]
    mulss   xmm2, xmm2
    addss   xmm2, xmm1
    mulss   xmm2, dword ptr [rdi + rcx + 12]
    addss   xmm0, xmm2
    inc     rax
    cmp     rdx, rax
    jne     .LBB0_2
    mulss   xmm0, dword ptr [rip + .LCPI0_0]
.LBB0_4:
    ret
.LCPI0_0:
    .long   0x3f000000
