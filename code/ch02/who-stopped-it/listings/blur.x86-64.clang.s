# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/smooth.c
blur:
    cmp     rdx, 2
    jl      .LBB1_7
    mov     eax, 1
    cmp     rdx, 9
    jb      .LBB1_5
    lea     rcx, [rdx - 1]
    mov     r8, rcx
    and     r8, -8
    lea     rax, [r8 + 1]
    xor     r9d, r9d
    movaps  xmm0, xmmword ptr [rip + .LCPI1_0]
.LBB1_3:
    movups  xmm1, xmmword ptr [rsi + 4*r9]
    movups  xmm2, xmmword ptr [rsi + 4*r9 + 4]
    movups  xmm3, xmmword ptr [rsi + 4*r9 + 16]
    movups  xmm4, xmmword ptr [rsi + 4*r9 + 20]
    mulps   xmm1, xmm0
    mulps   xmm3, xmm0
    mulps   xmm2, xmm0
    addps   xmm2, xmm1
    mulps   xmm4, xmm0
    addps   xmm4, xmm3
    movups  xmmword ptr [rdi + 4*r9 + 4], xmm2
    movups  xmmword ptr [rdi + 4*r9 + 20], xmm4
    add     r9, 8
    cmp     r8, r9
    jne     .LBB1_3
    cmp     rcx, r8
    je      .LBB1_7
.LBB1_5:
    movss   xmm0, dword ptr [rip + .LCPI1_1]
.LBB1_6:
    movss   xmm1, dword ptr [rsi + 4*rax - 4]
    mulss   xmm1, xmm0
    movss   xmm2, dword ptr [rsi + 4*rax]
    mulss   xmm2, xmm0
    addss   xmm2, xmm1
    movss   dword ptr [rdi + 4*rax], xmm2
    inc     rax
    cmp     rdx, rax
    jne     .LBB1_6
.LBB1_7:
    ret
.LCPI1_0:
    .long   0x3f000000
    .long   0x3f000000
    .long   0x3f000000
    .long   0x3f000000
.LCPI1_1:
    .long   0x3f000000
