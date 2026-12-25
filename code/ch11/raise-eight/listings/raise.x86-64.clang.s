# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/raise.c
raise:
    movd    xmm0, esi
    pshufd  xmm0, xmm0, 0
    movdqu  xmm1, xmmword ptr [rdi]
    movdqu  xmm2, xmmword ptr [rdi + 16]
    paddd   xmm1, xmm0
    movdqu  xmmword ptr [rdi], xmm1
    paddd   xmm2, xmm0
    movdqu  xmmword ptr [rdi + 16], xmm2
    ret
