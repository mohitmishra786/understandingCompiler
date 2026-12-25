# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/smooth.c
smooth:
    cmp     rsi, 1
    jle     .L1
    movss   xmm0, DWORD PTR [rdi]
    movss   xmm1, DWORD PTR .LC0[rip]
    lea     rax, [rdi+4]
    lea     rdx, [rdi+rsi*4]
.L3:
    movss   xmm2, DWORD PTR [rax]
    mulss   xmm0, xmm1
    add     rax, 4
    mulss   xmm2, xmm1
    addss   xmm0, xmm2
    movss   DWORD PTR [rax-4], xmm0
    cmp     rax, rdx
    jne     .L3
.L1:
    ret
.LC0:
    .long   1056964608
