# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S -masm=intel \
#   c/swim.c
swim:
    test    edx, edx
    jle     .L6
    lea     eax, [rdx-1]
    pxor    xmm1, xmm1
    cmp     eax, 2
    jbe     .L7
    mov     r8d, edx
    movss   xmm2, DWORD PTR .LC2[rip]
    xor     eax, eax
    shr     r8d, 2
    mov     ecx, r8d
    shufps  xmm2, xmm2, 0
    sal     rcx, 4
.L4:
    movups  xmm0, XMMWORD PTR [rdi+rax]
    movups  xmm4, XMMWORD PTR [rsi+rax]
    add     rax, 16
    mulps   xmm0, xmm2
    addps   xmm0, xmm4
    maxps   xmm1, xmm0
    cmp     rax, rcx
    jne     .L4
    movaps  xmm2, xmm1
    lea     eax, [0+r8*4]
    movhlps xmm2, xmm1
    maxps   xmm2, xmm1
    movaps  xmm0, xmm2
    shufps  xmm0, xmm2, 85
    maxps   xmm0, xmm2
    cmp     edx, eax
    je      .L1
    movdqa  xmm3, xmm1
    psrldq  xmm1, 8
    mov     ecx, eax
    movq    xmm2, xmm1
    movq    xmm1, xmm3
    maxps   xmm1, xmm2
.L3:
    sub     edx, eax
    cmp     edx, 1
    je      .L5
    movq    xmm0, QWORD PTR [rdi+rax*4]
    mulps   xmm0, XMMWORD PTR .LC4[rip]
    movq    xmm1, xmm1
    movq    xmm2, QWORD PTR [rsi+rax*4]
    mov     eax, edx
    and     eax, -2
    and     edx, 1
    movq    xmm0, xmm0
    addps   xmm0, xmm2
    movq    xmm0, xmm0
    maxps   xmm1, xmm0
    movdqa  xmm0, xmm1
    movq    xmm1, xmm1
    psrlq   xmm0, 32
    movq    xmm0, xmm0
    maxps   xmm0, xmm1
    je      .L1
    add     ecx, eax
.L5:
    movss   xmm1, DWORD PTR .LC2[rip]
    mulss   xmm1, DWORD PTR [rdi+rcx*4]
    addss   xmm1, DWORD PTR [rsi+rcx*4]
    maxss   xmm0, xmm1
    ret
.L6:
    pxor    xmm0, xmm0
.L1:
    ret
.L7:
    xor     eax, eax
    xor     ecx, ecx
    pxor    xmm0, xmm0
    jmp     .L3
.LC4:
    .long   1112014848
    .long   1112014848
    .long   0
    .long   0
