# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/digits.c
weight:
    pxor    xmm0, xmm0
    test    esi, esi
    jne     .L34
    ret
.L34:
    movss   xmm1, DWORD PTR [rdi]
    cmp     esi, 1
    je      .L29
    movss   xmm2, DWORD PTR [rdi+4]
    cmp     esi, 2
    jne     .L35
.L30:
    addss   xmm0, xmm2
.L29:
    addss   xmm0, xmm1
    ret
.L35:
    movss   xmm3, DWORD PTR [rdi+8]
    cmp     esi, 3
    jne     .L36
    addss   xmm0, xmm3
    jmp     .L30
.L36:
    sub     rsp, 24
    movss   xmm4, DWORD PTR [rdi+12]
    sub     esi, 4
    add     rdi, 16
    movss   DWORD PTR [rsp+12], xmm3
    movss   DWORD PTR [rsp+8], xmm2
    movss   DWORD PTR [rsp+4], xmm1
    movss   DWORD PTR [rsp], xmm4
    call    weight
    addss   xmm0, DWORD PTR [rsp]
    movss   xmm3, DWORD PTR [rsp+12]
    movss   xmm2, DWORD PTR [rsp+8]
    movss   xmm1, DWORD PTR [rsp+4]
    add     rsp, 24
    addss   xmm0, xmm3
    addss   xmm0, xmm2
    addss   xmm0, xmm1
    ret
