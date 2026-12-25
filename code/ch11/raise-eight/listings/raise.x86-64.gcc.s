# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/raise.c
raise:
    movdqu  xmm1, XMMWORD PTR [rdi]
    movdqu  xmm3, XMMWORD PTR [rdi+16]
    movd    xmm2, esi
    pshufd  xmm0, xmm2, 0
    paddd   xmm1, xmm0
    paddd   xmm0, xmm3
    movups  XMMWORD PTR [rdi], xmm1
    movups  XMMWORD PTR [rdi+16], xmm0
    ret
