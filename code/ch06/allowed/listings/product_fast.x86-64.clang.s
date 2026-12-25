# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -ffast-math -S -masm=intel c/allowed.c
product:
    test    rsi, rsi
    jle     .LBB0_1
    cmp     rsi, 8
    jae     .LBB0_5
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    xor     eax, eax
    jmp     .LBB0_4
.LBB0_1:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    ret
.LBB0_5:
    movabs  rax, 9223372036854775800
    and     rax, rsi
    movaps  xmm0, xmmword ptr [rip + .LCPI0_1]
    xor     ecx, ecx
    movaps  xmm1, xmm0
.LBB0_6:
    movups  xmm2, xmmword ptr [rdi + 4*rcx]
    mulps   xmm1, xmm2
    movups  xmm2, xmmword ptr [rdi + 4*rcx + 16]
    mulps   xmm0, xmm2
    add     rcx, 8
    cmp     rax, rcx
    jne     .LBB0_6
    mulps   xmm0, xmm1
    movaps  xmm1, xmm0
    unpckhpd xmm1, xmm0
    mulps   xmm1, xmm0
    movaps  xmm0, xmm1
    shufps  xmm0, xmm1, 85
    mulss   xmm0, xmm1
    jmp     .LBB0_8
.LBB0_4:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    inc     rax
.LBB0_8:
    cmp     rsi, rax
    jne     .LBB0_4
    ret
.LCPI0_0:
    .long   0x3f800000
.LCPI0_1:
    .long   0x3f800000
    .long   0x3f800000
    .long   0x3f800000
    .long   0x3f800000
