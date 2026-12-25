# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S \
#   -masm=intel c/swim.c
swim:
    test    edx, edx
    jle     .LBB0_1
    mov     eax, edx
    cmp     edx, 8
    jae     .LBB0_4
    xorps   xmm0, xmm0
    xor     ecx, ecx
    jmp     .LBB0_7
.LBB0_1:
    xorps   xmm0, xmm0
    ret
.LBB0_4:
    mov     ecx, eax
    and     ecx, 2147483640
    mov     edx, eax
    shr     edx, 3
    and     edx, 268435455
    shl     rdx, 5
    xorps   xmm1, xmm1
    xor     r8d, r8d
    movaps  xmm0, xmmword ptr [rip + .LCPI0_0]
    xorps   xmm2, xmm2
.LBB0_5:
    movups  xmm3, xmmword ptr [rdi + r8]
    movups  xmm4, xmmword ptr [rdi + r8 + 16]
    movups  xmm5, xmmword ptr [rsi + r8]
    movups  xmm6, xmmword ptr [rsi + r8 + 16]
    mulps   xmm3, xmm0
    addps   xmm3, xmm5
    maxps   xmm1, xmm3
    mulps   xmm4, xmm0
    addps   xmm4, xmm6
    maxps   xmm2, xmm4
    add     r8, 32
    cmp     rdx, r8
    jne     .LBB0_5
    maxps   xmm1, xmm2
    movaps  xmm0, xmm1
    unpckhpd xmm0, xmm1
    maxps   xmm0, xmm1
    movaps  xmm1, xmm0
    shufps  xmm1, xmm0, 85
    maxss   xmm0, xmm1
    cmp     ecx, eax
    je      .LBB0_9
.LBB0_7:
    movss   xmm1, dword ptr [rip + .LCPI0_1]
.LBB0_8:
    movss   xmm2, dword ptr [rdi + 4*rcx]
    mulss   xmm2, xmm1
    addss   xmm2, dword ptr [rsi + 4*rcx]
    maxss   xmm0, xmm2
    inc     rcx
    cmp     rax, rcx
    jne     .LBB0_8
.LBB0_9:
    ret
.LCPI0_0:
    .long   0x42480000
    .long   0x42480000
    .long   0x42480000
    .long   0x42480000
.LCPI0_1:
    .long   0x42480000
