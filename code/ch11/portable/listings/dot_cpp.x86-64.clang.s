# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/dot.cc
dot_cpp:
    xorps   xmm1, xmm1
    xorps   xmm0, xmm0
    cmp     rdx, 8
    jl      .LBB0_5
    add     rdx, -8
    mov     rcx, rdx
    shr     rcx, 3
    je      .LBB0_2
    inc     rcx
    and     rcx, -2
    xor     eax, eax
.LBB0_7:
    movups  xmm2, xmmword ptr [rdi + 4*rax]
    movups  xmm3, xmmword ptr [rdi + 4*rax + 16]
    movups  xmm4, xmmword ptr [rdi + 4*rax + 32]
    movups  xmm5, xmmword ptr [rdi + 4*rax + 48]
    movups  xmm6, xmmword ptr [rsi + 4*rax]
    mulps   xmm6, xmm2
    movaps  xmm2, xmm1
    addps   xmm2, xmm6
    movups  xmm1, xmmword ptr [rsi + 4*rax + 16]
    mulps   xmm1, xmm3
    movaps  xmm3, xmm0
    addps   xmm3, xmm1
    movups  xmm1, xmmword ptr [rsi + 4*rax + 32]
    mulps   xmm1, xmm4
    addps   xmm1, xmm2
    movups  xmm0, xmmword ptr [rsi + 4*rax + 48]
    mulps   xmm0, xmm5
    addps   xmm0, xmm3
    add     rax, 16
    add     rcx, -2
    jne     .LBB0_7
    test    dl, 8
    je      .LBB0_4
    jmp     .LBB0_5
.LBB0_2:
    xor     eax, eax
.LBB0_4:
    movaps  xmm2, xmm0
    movaps  xmm0, xmm1
    movups  xmm3, xmmword ptr [rdi + 4*rax]
    movups  xmm4, xmmword ptr [rdi + 4*rax + 16]
    movups  xmm1, xmmword ptr [rsi + 4*rax]
    mulps   xmm1, xmm3
    addps   xmm1, xmm0
    movups  xmm0, xmmword ptr [rsi + 4*rax + 16]
    mulps   xmm0, xmm4
    addps   xmm0, xmm2
.LBB0_5:
    xorps   xmm2, xmm2
    addss   xmm2, xmm1
    movaps  xmm3, xmm1
    shufps  xmm3, xmm1, 85
    addss   xmm3, xmm2
    movaps  xmm2, xmm1
    unpckhpd xmm2, xmm1
    addss   xmm2, xmm3
    shufps  xmm1, xmm1, 255
    addss   xmm1, xmm2
    addss   xmm1, xmm0
    movaps  xmm2, xmm0
    shufps  xmm2, xmm0, 85
    addss   xmm2, xmm1
    movaps  xmm1, xmm0
    unpckhpd xmm1, xmm0
    addss   xmm1, xmm2
    shufps  xmm0, xmm0, 255
    addss   xmm0, xmm1
    ret
