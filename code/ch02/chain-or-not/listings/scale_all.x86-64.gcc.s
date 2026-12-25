# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
scale_all:
    movaps  xmm1, xmm0
    test    rsi, rsi
    jle     .L13
    lea     rax, [rdi+rsi*4]
.L15:
    movss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    mulss   xmm0, xmm1
    movss   DWORD PTR [rdi-4], xmm0
    cmp     rdi, rax
    jne     .L15
.L13:
    ret
