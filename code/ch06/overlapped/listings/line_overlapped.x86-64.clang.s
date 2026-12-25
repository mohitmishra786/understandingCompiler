# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/overlapped.c
line_overlapped:
    movss   xmm2, dword ptr [rsi + 4]
    movss   xmm1, dword ptr [rsi]
    mulss   xmm1, xmm0
    cmp     rdx, 3
    jl      .LBB1_1
    lea     rax, [rdx - 2]
    xor     ecx, ecx
    movss   xmm4, dword ptr [rip + .LCPI1_0]
.LBB1_4:
    addss   xmm1, xmm4
    movss   dword ptr [rdi + 4*rcx], xmm1
    movss   xmm3, dword ptr [rsi + 4*rcx + 8]
    inc     rcx
    mulss   xmm2, xmm0
    movaps  xmm1, xmm2
    movaps  xmm2, xmm3
    cmp     rax, rcx
    jne     .LBB1_4
    jmp     .LBB1_2
.LBB1_1:
    movaps  xmm3, xmm2
.LBB1_2:
    movss   xmm2, dword ptr [rip + .LCPI1_0]
    addss   xmm1, xmm2
    movss   dword ptr [rdi + 4*rdx - 8], xmm1
    mulss   xmm3, xmm0
    addss   xmm3, xmm2
    movss   dword ptr [rdi + 4*rdx - 4], xmm3
    ret
.LCPI1_0:
    .long   0x3f800000
