# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel saxpy.c
scale_and_add:
    test    edx, edx
    jle     .LBB0_7
    mov     eax, edx
    cmp     edx, 4
    jae     .LBB0_3
    xor     ecx, ecx
    jmp     .LBB0_6
.LBB0_3:
    mov     ecx, eax
    and     ecx, 2147483644
    movaps  xmm1, xmm0
    shufps  xmm1, xmm0, 0
    mov     edx, eax
    shr     edx, 2
    and     edx, 536870911
    shl     rdx, 4
    xor     r8d, r8d
.LBB0_4:
    movups  xmm2, xmmword ptr [rsi + r8]
    mulps   xmm2, xmm1
    movups  xmm3, xmmword ptr [rdi + r8]
    addps   xmm3, xmm2
    movups  xmmword ptr [rdi + r8], xmm3
    add     r8, 16
    cmp     rdx, r8
    jne     .LBB0_4
    cmp     ecx, eax
    je      .LBB0_7
.LBB0_6:
    movss   xmm1, dword ptr [rsi + 4*rcx]
    mulss   xmm1, xmm0
    addss   xmm1, dword ptr [rdi + 4*rcx]
    movss   dword ptr [rdi + 4*rcx], xmm1
    inc     rcx
    cmp     rax, rcx
    jne     .LBB0_6
.LBB0_7:
    ret
