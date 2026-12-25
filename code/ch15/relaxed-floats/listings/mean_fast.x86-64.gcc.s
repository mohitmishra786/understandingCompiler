# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -ffast-math -S -masm=intel c/mean.c
mean:
    test    esi, esi
    jle     .L4
    mov     edx, esi
    pxor    xmm0, xmm0
    lea     rax, [rdi+rdx*4]
    and     edx, 1
    je      .L3
    movss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rax, rdi
    je      .L11
.L3:
    addss   xmm0, DWORD PTR [rdi]
    add     rdi, 8
    addss   xmm0, DWORD PTR [rdi-4]
    cmp     rax, rdi
    jne     .L3
.L11:
    pxor    xmm1, xmm1
    cvtsi2ss xmm1, esi
    divss   xmm0, xmm1
    ret
.L4:
    movss   xmm0, DWORD PTR .LC1[rip]
    ret
.LC1:
    .long   2143289344
