# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/limit.c
limit_four:
    test    rsi, rsi
    jle     .L7
    lea     rax, [-4+rsi*4]
    movd    xmm4, edx
    and     rax, -16
    pshufd  xmm2, xmm4, 0
    lea     rax, [rdi+16+rax]
.L9:
    movdqu  xmm1, XMMWORD PTR [rdi]
    add     rdi, 16
    movdqa  xmm0, xmm1
    pcmpgtd xmm0, xmm2
    movdqa  xmm3, xmm0
    pand    xmm0, xmm2
    pandn   xmm3, xmm1
    por     xmm0, xmm3
    movups  XMMWORD PTR [rdi-16], xmm0
    cmp     rax, rdi
    jne     .L9
.L7:
    ret
