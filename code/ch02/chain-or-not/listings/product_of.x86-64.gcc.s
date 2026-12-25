# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
product_of:
    test    rsi, rsi
    jle     .L4
    lea     rax, [rdi+rsi*4]
    and     esi, 1
    movss   xmm0, DWORD PTR .LC0[rip]
    je      .L3
    mulss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rdi, rax
    je      .L12
.L3:
    mulss   xmm0, DWORD PTR [rdi]
    add     rdi, 8
    mulss   xmm0, DWORD PTR [rdi-4]
    cmp     rdi, rax
    jne     .L3
    ret
.L4:
    movss   xmm0, DWORD PTR .LC0[rip]
    ret
.L12:
    ret
.LC0:
    .long   1065353216
