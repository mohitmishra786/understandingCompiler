# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/dot.c
dot_bytes:
    mov     rcx, rdx
    test    rdx, rdx
    jle     .L7
    lea     rax, [rdx-1]
    pxor    xmm5, xmm5
    cmp     rax, 30
    jbe     .L8
    and     rdx, -32
    movdqa  xmm6, xmm5
    movdqa  xmm4, xmm5
    xor     eax, eax
    movdqa  xmm2, xmm5
.L4:
    movdqu  xmm1, XMMWORD PTR [rsi+rax]
    movdqa  xmm8, xmm2
    movdqu  xmm0, XMMWORD PTR [rdi+rax]
    pcmpgtb xmm8, xmm1
    movdqa  xmm3, xmm0
    movdqa  xmm7, xmm1
    punpcklbw xmm3, xmm2
    punpckhbw xmm0, xmm2
    punpcklbw xmm7, xmm8
    punpckhbw xmm1, xmm8
    movdqa  xmm8, xmm2
    pmaddwd xmm3, xmm7
    pmaddwd xmm0, xmm1
    movdqu  xmm1, XMMWORD PTR [rsi+16+rax]
    paddd   xmm0, xmm4
    movdqa  xmm4, xmm3
    pcmpgtb xmm8, xmm1
    paddd   xmm4, xmm0
    movdqu  xmm0, XMMWORD PTR [rdi+16+rax]
    movdqa  xmm7, xmm1
    add     rax, 32
    movdqa  xmm3, xmm0
    punpckhbw xmm0, xmm2
    punpcklbw xmm3, xmm2
    punpcklbw xmm7, xmm8
    punpckhbw xmm1, xmm8
    pmaddwd xmm3, xmm7
    pmaddwd xmm0, xmm1
    paddd   xmm0, xmm6
    movdqa  xmm6, xmm3
    paddd   xmm6, xmm0
    cmp     rdx, rax
    jne     .L4
    paddd   xmm4, xmm6
    movdqa  xmm0, xmm4
    psrldq  xmm0, 8
    paddd   xmm0, xmm4
    movdqa  xmm1, xmm0
    psrldq  xmm1, 4
    paddd   xmm0, xmm1
    movd    eax, xmm0
    cmp     rcx, rdx
    je      .L1
    movdqa  xmm0, xmm4
    psrldq  xmm4, 8
    mov     r8, rdx
    paddd   xmm0, xmm4
.L3:
    mov     r10, rcx
    sub     r10, rdx
    lea     r9, [r10-1]
    cmp     r9, 6
    jbe     .L5
    lea     rax, [rdi+rdx]
    add     rdx, rsi
    movdqa  xmm4, xmm5
    mov     r9, r10
    movq    xmm1, QWORD PTR [rdx]
    movq    xmm3, QWORD PTR [rax]
    shr     r9, 3
    pcmpgtb xmm4, xmm1
    movdqa  xmm6, xmm3
    movdqa  xmm2, xmm1
    punpcklbw xmm6, xmm5
    punpcklbw xmm3, xmm5
    pshufd  xmm3, xmm3, 78
    punpcklbw xmm2, xmm4
    punpcklbw xmm1, xmm4
    pmullw  xmm2, xmm6
    pshufd  xmm1, xmm1, 78
    pmullw  xmm1, xmm3
    movdqa  xmm3, xmm2
    movdqa  xmm4, xmm2
    psraw   xmm3, 15
    punpcklwd xmm4, xmm3
    punpcklwd xmm2, xmm3
    movdqa  xmm3, xmm1
    paddd   xmm0, xmm4
    pshufd  xmm2, xmm2, 78
    paddd   xmm0, xmm2
    movdqa  xmm2, xmm1
    psraw   xmm2, 15
    punpcklwd xmm3, xmm2
    punpcklwd xmm1, xmm2
    paddd   xmm0, xmm3
    pshufd  xmm1, xmm1, 78
    paddd   xmm0, xmm1
    cmp     r9, 1
    je      .L6
    movq    xmm1, QWORD PTR [rdx+8]
    movdqa  xmm4, xmm5
    movq    xmm2, QWORD PTR [rax+8]
    pcmpgtb xmm4, xmm1
    movdqa  xmm6, xmm2
    movdqa  xmm3, xmm1
    punpcklbw xmm6, xmm5
    punpcklbw xmm2, xmm5
    pshufd  xmm2, xmm2, 78
    punpcklbw xmm3, xmm4
    punpcklbw xmm1, xmm4
    pmullw  xmm3, xmm6
    pshufd  xmm1, xmm1, 78
    pmullw  xmm1, xmm2
    movdqa  xmm4, xmm3
    movdqa  xmm2, xmm3
    psraw   xmm4, 15
    punpcklwd xmm2, xmm4
    punpcklwd xmm3, xmm4
    paddd   xmm0, xmm2
    pshufd  xmm3, xmm3, 78
    movdqa  xmm2, xmm1
    psraw   xmm2, 15
    paddd   xmm0, xmm3
    movdqa  xmm3, xmm1
    punpcklwd xmm1, xmm2
    punpcklwd xmm3, xmm2
    pshufd  xmm1, xmm1, 78
    paddd   xmm0, xmm3
    paddd   xmm0, xmm1
    cmp     r9, 2
    je      .L6
    movq    xmm1, QWORD PTR [rdx+16]
    movdqa  xmm4, xmm5
    movq    xmm2, QWORD PTR [rax+16]
    pcmpgtb xmm4, xmm1
    movdqa  xmm6, xmm2
    movdqa  xmm3, xmm1
    punpcklbw xmm6, xmm5
    punpcklbw xmm2, xmm5
    pshufd  xmm2, xmm2, 78
    punpcklbw xmm3, xmm4
    punpcklbw xmm1, xmm4
    pmullw  xmm3, xmm6
    pshufd  xmm1, xmm1, 78
    pmullw  xmm1, xmm2
    movdqa  xmm4, xmm3
    movdqa  xmm2, xmm3
    psraw   xmm4, 15
    punpcklwd xmm2, xmm4
    punpcklwd xmm3, xmm4
    paddd   xmm0, xmm2
    pshufd  xmm3, xmm3, 78
    movdqa  xmm2, xmm1
    psraw   xmm2, 15
    paddd   xmm0, xmm3
    movdqa  xmm3, xmm1
    punpcklwd xmm1, xmm2
    punpcklwd xmm3, xmm2
    pshufd  xmm1, xmm1, 78
    paddd   xmm0, xmm3
    paddd   xmm0, xmm1
.L6:
    movdqa  xmm1, xmm0
    sal     r9, 3
    psrlq   xmm1, 32
    paddd   xmm0, xmm1
    movd    eax, xmm0
    cmp     r10, r9
    je      .L1
    add     r8, r9
.L5:
    movzx   edx, BYTE PTR [rdi+r8]
    movsx   r9d, BYTE PTR [rsi+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+1]
    cmp     rcx, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+1+r8]
    movsx   r9d, BYTE PTR [rsi+1+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+2]
    cmp     rcx, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+2+r8]
    movsx   r9d, BYTE PTR [rsi+2+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+3]
    cmp     rcx, rdx
    jle     .L1
    movsx   edx, BYTE PTR [rsi+3+r8]
    movzx   r9d, BYTE PTR [rdi+3+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+4]
    cmp     rcx, rdx
    jle     .L1
    movsx   edx, BYTE PTR [rsi+4+r8]
    movzx   r9d, BYTE PTR [rdi+4+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+5]
    cmp     rdx, rcx
    jge     .L1
    movzx   edx, BYTE PTR [rdi+5+r8]
    movsx   r9d, BYTE PTR [rsi+5+r8]
    imul    edx, r9d
    add     eax, edx
    lea     rdx, [r8+6]
    cmp     rcx, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+6+r8]
    movsx   ecx, BYTE PTR [rsi+6+r8]
    imul    edx, ecx
    add     eax, edx
    ret
.L7:
    xor     eax, eax
.L1:
    ret
.L8:
    movdqa  xmm0, xmm5
    xor     edx, edx
    xor     r8d, r8d
    xor     eax, eax
    jmp     .L3
