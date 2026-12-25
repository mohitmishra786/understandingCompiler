# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/chains.c
four_chains:
    test    rsi, rsi
    jle     .L4
    movss   xmm2, DWORD PTR .LC0[rip]
    lea     rax, [-4+rsi*4]
    and     rax, -16
    lea     rax, [rdi+16+rax]
    movaps  xmm3, xmm2
    movaps  xmm0, xmm2
    movaps  xmm1, xmm2
.L3:
    mulss   xmm1, DWORD PTR [rdi]
    add     rdi, 16
    mulss   xmm0, DWORD PTR [rdi-12]
    mulss   xmm3, DWORD PTR [rdi-8]
    mulss   xmm2, DWORD PTR [rdi-4]
    cmp     rax, rdi
    jne     .L3
    mulss   xmm0, xmm1
    mulss   xmm0, xmm3
    mulss   xmm0, xmm2
    ret
.L4:
    movss   xmm0, DWORD PTR .LC0[rip]
    ret
.LC0:
    .long   1065353216
