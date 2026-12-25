# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/smooth.c
blur:
    cmp     rdx, 1
    jle     .L6
    lea     rax, [rdx-2]
    cmp     rax, 2
    jbe     .L11
    lea     r9, [rdx-1]
    movss   xmm2, DWORD PTR .LC0[rip]
    xor     eax, eax
    mov     r8, r9
    shr     r8, 2
    shufps  xmm2, xmm2, 0
    mov     rcx, r8
    sal     rcx, 4
.L9:
    movups  xmm0, XMMWORD PTR [rsi+4+rax]
    movups  xmm1, XMMWORD PTR [rsi+rax]
    mulps   xmm0, xmm2
    mulps   xmm1, xmm2
    addps   xmm0, xmm1
    movups  XMMWORD PTR [rdi+4+rax], xmm0
    add     rax, 16
    cmp     rax, rcx
    jne     .L9
    lea     rax, [0+r8*4]
    lea     rcx, [rax+1]
    cmp     rax, r9
    je      .L6
.L8:
    sub     rdx, rax
    cmp     rdx, 2
    je      .L10
    movaps  xmm2, XMMWORD PTR .LC3[rip]
    movq    xmm0, QWORD PTR [rsi+rax*4]
    sub     rdx, 1
    movq    xmm1, QWORD PTR [rsi+4+rax*4]
    mulps   xmm0, xmm2
    mulps   xmm1, xmm2
    movq    xmm0, xmm0
    movq    xmm1, xmm1
    addps   xmm0, xmm1
    movlps  QWORD PTR [rdi+4+rax*4], xmm0
    mov     rax, rdx
    and     rax, -2
    and     edx, 1
    je      .L6
    add     rcx, rax
.L10:
    movss   xmm0, DWORD PTR .LC0[rip]
    movss   xmm1, DWORD PTR [rsi-4+rcx*4]
    mulss   xmm1, xmm0
    mulss   xmm0, DWORD PTR [rsi+rcx*4]
    addss   xmm1, xmm0
    movss   DWORD PTR [rdi+rcx*4], xmm1
.L6:
    ret
.L11:
    xor     eax, eax
    mov     ecx, 1
    jmp     .L8
.LC3:
    .long   1056964608
    .long   1056964608
    .long   0
    .long   0
