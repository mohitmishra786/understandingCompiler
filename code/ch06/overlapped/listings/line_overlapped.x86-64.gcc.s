# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/overlapped.c
line_overlapped:
    movss   xmm1, DWORD PTR [rsi]
    movss   xmm2, DWORD PTR [rsi+4]
    mulss   xmm1, xmm0
    cmp     rdx, 2
    jle     .L12
    movss   xmm3, DWORD PTR .LC0[rip]
    sub     rdx, 2
    xor     eax, eax
.L8:
    mulss   xmm2, xmm0
    addss   xmm1, xmm3
    movss   DWORD PTR [rdi+rax*4], xmm1
    movaps  xmm1, xmm2
    movss   xmm2, DWORD PTR [rsi+8+rax*4]
    add     rax, 1
    cmp     rax, rdx
    jne     .L8
.L7:
    mulss   xmm0, xmm2
    addss   xmm1, xmm3
    movss   DWORD PTR [rdi+rdx*4], xmm1
    addss   xmm0, xmm3
    movss   DWORD PTR [rdi+4+rdx*4], xmm0
    ret
.L12:
    movss   xmm3, DWORD PTR .LC0[rip]
    sub     rdx, 2
    jmp     .L7
.LC0:
    .long   1065353216
