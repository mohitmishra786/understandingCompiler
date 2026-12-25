# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/bodies.c
energy_apart:
    test    rdx, rdx
    jle     .LBB1_1
    mov     rax, qword ptr [rdi + 24]
    mov     rcx, qword ptr [rdi + 32]
    mov     r8, qword ptr [rdi + 40]
    mov     rdi, qword ptr [rdi + 48]
    xorps   xmm0, xmm0
    xor     r9d, r9d
.LBB1_5:
    movsxd  r10, dword ptr [rsi + 4*r9]
    movss   xmm1, dword ptr [rcx + 4*r10]
    movss   xmm2, dword ptr [r8 + 4*r10]
    mulss   xmm2, xmm2
    mulss   xmm1, xmm1
    addss   xmm1, xmm2
    movss   xmm2, dword ptr [rdi + 4*r10]
    mulss   xmm2, xmm2
    addss   xmm2, xmm1
    mulss   xmm2, dword ptr [rax + 4*r10]
    addss   xmm0, xmm2
    inc     r9
    cmp     rdx, r9
    jne     .LBB1_5
    mulss   xmm0, dword ptr [rip + .LCPI1_0]
    ret
.LBB1_1:
    xorps   xmm0, xmm0
    ret
.LCPI1_0:
    .long   0x3f000000
