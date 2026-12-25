# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/bodies.c
energy:
    test    rdx, rdx
    jle     .L4
    lea     rdx, [rsi+rdx*4]
    pxor    xmm0, xmm0
.L3:
    movsxd  rax, DWORD PTR [rsi]
    add     rsi, 4
    sal     rax, 5
    add     rax, rdi
    movss   xmm1, DWORD PTR [rax+16]
    movss   xmm3, DWORD PTR [rax+20]
    movss   xmm2, DWORD PTR [rax+24]
    mulss   xmm1, xmm1
    mulss   xmm3, xmm3
    mulss   xmm2, xmm2
    addss   xmm1, xmm3
    addss   xmm1, xmm2
    mulss   xmm1, DWORD PTR [rax+12]
    addss   xmm0, xmm1
    cmp     rdx, rsi
    jne     .L3
    mulss   xmm0, DWORD PTR .LC1[rip]
    ret
.L4:
    pxor    xmm0, xmm0
    ret
.LC1:
    .long   1056964608
