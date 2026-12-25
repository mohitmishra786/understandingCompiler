# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel saxpy.c
scale_and_add:
    movaps  xmm3, xmm0
    shufps  xmm3, xmm3, 0
    test    edx, edx
    jle     .L1
    lea     eax, [rdx-1]
    cmp     eax, 2
    jbe     .L6
    mov     r8d, edx
    movaps  xmm2, xmm3
    xor     eax, eax
    shr     r8d, 2
    mov     ecx, r8d
    sal     rcx, 4
.L4:
    movups  xmm1, XMMWORD PTR [rsi+rax]
    movups  xmm4, XMMWORD PTR [rdi+rax]
    mulps   xmm1, xmm2
    addps   xmm1, xmm4
    movups  XMMWORD PTR [rdi+rax], xmm1
    add     rax, 16
    cmp     rax, rcx
    jne     .L4
    lea     eax, [0+r8*4]
    mov     ecx, eax
    cmp     edx, eax
    je      .L1
.L3:
    sub     edx, eax
    cmp     edx, 1
    je      .L5
    movq    xmm1, QWORD PTR [rsi+rax*4]
    movq    xmm3, xmm3
    movq    xmm2, QWORD PTR [rdi+rax*4]
    mulps   xmm1, xmm3
    movq    xmm1, xmm1
    addps   xmm1, xmm2
    movlps  QWORD PTR [rdi+rax*4], xmm1
    mov     eax, edx
    and     eax, -2
    and     edx, 1
    je      .L1
    add     ecx, eax
.L5:
    mulss   xmm0, DWORD PTR [rsi+rcx*4]
    addss   xmm0, DWORD PTR [rdi+rcx*4]
    movss   DWORD PTR [rdi+rcx*4], xmm0
.L1:
    ret
.L6:
    xor     eax, eax
    xor     ecx, ecx
    jmp     .L3
