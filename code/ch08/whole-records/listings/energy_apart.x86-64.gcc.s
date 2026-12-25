# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/bodies.c
energy_apart:
    mov     rax, rdi
    test    rdx, rdx
    jle     .L10
    mov     r9, QWORD PTR [rdi+24]
    mov     r8, QWORD PTR [rdi+32]
    lea     rdx, [rsi+rdx*4]
    pxor    xmm0, xmm0
    mov     rdi, QWORD PTR [rdi+40]
    mov     rcx, QWORD PTR [rax+48]
.L9:
    movsxd  rax, DWORD PTR [rsi]
    add     rsi, 4
    movss   xmm1, DWORD PTR [r8+rax*4]
    movss   xmm3, DWORD PTR [rdi+rax*4]
    movss   xmm2, DWORD PTR [rcx+rax*4]
    mulss   xmm1, xmm1
    mulss   xmm3, xmm3
    mulss   xmm2, xmm2
    addss   xmm1, xmm3
    addss   xmm1, xmm2
    mulss   xmm1, DWORD PTR [r9+rax*4]
    addss   xmm0, xmm1
    cmp     rdx, rsi
    jne     .L9
    mulss   xmm0, DWORD PTR .LC1[rip]
    ret
.L10:
    pxor    xmm0, xmm0
    ret
.LC1:
    .long   1056964608
