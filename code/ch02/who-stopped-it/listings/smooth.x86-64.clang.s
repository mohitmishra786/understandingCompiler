# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/smooth.c
smooth:
    cmp     rsi, 2
    jl      .LBB0_6
    movss   xmm0, dword ptr [rdi]
    mov     eax, 1
    je      .LBB0_5
    dec     rsi
    mov     rcx, rsi
    and     rcx, -2
    neg     rcx
    movss   xmm1, dword ptr [rip + .LCPI0_0]
.LBB0_3:
    mulss   xmm0, xmm1
    movss   xmm2, dword ptr [rdi + 4*rax]
    mulss   xmm2, xmm1
    addss   xmm2, xmm0
    movss   dword ptr [rdi + 4*rax], xmm2
    mulss   xmm2, xmm1
    movss   xmm0, dword ptr [rdi + 4*rax + 4]
    mulss   xmm0, xmm1
    addss   xmm0, xmm2
    movss   dword ptr [rdi + 4*rax + 4], xmm0
    lea     rdx, [rcx + rax]
    add     rdx, 2
    add     rax, 2
    cmp     rdx, 1
    jne     .LBB0_3
    test    sil, 1
    je      .LBB0_6
.LBB0_5:
    movss   xmm1, dword ptr [rip + .LCPI0_0]
    mulss   xmm0, xmm1
    mulss   xmm1, dword ptr [rdi + 4*rax]
    addss   xmm1, xmm0
    movss   dword ptr [rdi + 4*rax], xmm1
.LBB0_6:
    ret
.LCPI0_0:
    .long   0x3f000000
