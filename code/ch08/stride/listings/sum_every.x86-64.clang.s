# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/every.c
sum_every:
    test    rsi, rsi
    jle     .LBB0_1
    cmp     rsi, 4
    setb    al
    cmp     rdx, 1
    setne   cl
    or      cl, al
    jne     .LBB0_3
    movabs  rcx, 9223372036854775806
    and     rcx, rsi
    pxor    xmm0, xmm0
    xor     eax, eax
.LBB0_5:
    movq    xmm1, qword ptr [rdi + 4*rax]
    pxor    xmm2, xmm2
    pcmpgtd xmm2, xmm1
    punpckldq xmm1, xmm2
    paddq   xmm0, xmm1
    add     rax, 2
    cmp     rcx, rax
    jne     .LBB0_5
    pshufd  xmm1, xmm0, 238
    paddq   xmm1, xmm0
    movq    rax, xmm1
    cmp     rsi, rcx
    jne     .LBB0_7
    jmp     .LBB0_8
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_3:
    xor     ecx, ecx
    xor     eax, eax
.LBB0_7:
    movsxd  r8, dword ptr [rdi + 4*rcx]
    add     rax, r8
    add     rcx, rdx
    cmp     rcx, rsi
    jl      .LBB0_7
.LBB0_8:
    ret
