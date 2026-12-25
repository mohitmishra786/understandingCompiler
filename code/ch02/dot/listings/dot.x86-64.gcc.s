# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/dot.c
dot:
    mov     r8, rdx
    test    rdx, rdx
    jle     .L6
    lea     rax, [rdx-1]
    cmp     rax, 2
    jbe     .L7
    shr     rdx, 2
    xor     eax, eax
    pxor    xmm0, xmm0
    mov     rcx, rdx
    sal     rcx, 4
.L4:
    movups  xmm1, XMMWORD PTR [rdi+rax]
    movups  xmm3, XMMWORD PTR [rsi+rax]
    add     rax, 16
    mulps   xmm1, xmm3
    addss   xmm0, xmm1
    movaps  xmm2, xmm1
    shufps  xmm2, xmm1, 85
    addss   xmm0, xmm2
    movaps  xmm2, xmm1
    unpckhps xmm2, xmm1
    shufps  xmm1, xmm1, 255
    addss   xmm0, xmm2
    addss   xmm0, xmm1
    cmp     rax, rcx
    jne     .L4
    lea     rax, [0+rdx*4]
    cmp     r8, rax
    je      .L1
.L5:
    movss   xmm1, DWORD PTR [rsi+rax*4]
    mulss   xmm1, DWORD PTR [rdi+rax*4]
    add     rax, 1
    addss   xmm0, xmm1
    cmp     r8, rax
    jg      .L5
    ret
.L6:
    pxor    xmm0, xmm0
.L1:
    ret
.L7:
    xor     eax, eax
    pxor    xmm0, xmm0
    jmp     .L5
