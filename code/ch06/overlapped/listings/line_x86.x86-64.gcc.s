# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/overlapped.c
line:
    movaps  xmm1, xmm0
    test    rdx, rdx
    jle     .L1
    movss   xmm2, DWORD PTR .LC0[rip]
    xor     eax, eax
.L3:
    movss   xmm0, DWORD PTR [rsi+rax*4]
    mulss   xmm0, xmm1
    addss   xmm0, xmm2
    movss   DWORD PTR [rdi+rax*4], xmm0
    add     rax, 1
    cmp     rdx, rax
    jne     .L3
.L1:
    ret
.LC0:
    .long   1065353216
