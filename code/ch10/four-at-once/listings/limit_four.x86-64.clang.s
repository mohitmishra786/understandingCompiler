# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/limit.c
limit_four:
    test    rsi, rsi
    jle     .LBB1_3
    movd    xmm0, edx
    pshufd  xmm0, xmm0, 0
    xor     eax, eax
.LBB1_2:
    movdqu  xmm1, xmmword ptr [rdi + 4*rax]
    movdqa  xmm2, xmm1
    pcmpgtd xmm2, xmm0
    movdqa  xmm3, xmm2
    pand    xmm3, xmm0
    pandn   xmm2, xmm1
    por     xmm2, xmm3
    movdqu  xmmword ptr [rdi + 4*rax], xmm2
    add     rax, 4
    cmp     rax, rsi
    jl      .LBB1_2
.LBB1_3:
    ret
