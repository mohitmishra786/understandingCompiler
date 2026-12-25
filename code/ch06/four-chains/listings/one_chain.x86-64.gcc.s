# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/chains.c
one_chain:
    test    rsi, rsi
    jle     .L10
    lea     rax, [-4+rsi*4]
    movss   xmm0, DWORD PTR .LC0[rip]
    and     rax, -16
    lea     rax, [rdi+16+rax]
.L9:
    mulss   xmm0, DWORD PTR [rdi]
    add     rdi, 16
    mulss   xmm0, DWORD PTR [rdi-12]
    mulss   xmm0, DWORD PTR [rdi-8]
    mulss   xmm0, DWORD PTR [rdi-4]
    cmp     rax, rdi
    jne     .L9
    ret
.L10:
    movss   xmm0, DWORD PTR .LC0[rip]
    ret
.LC0:
    .long   1065353216
