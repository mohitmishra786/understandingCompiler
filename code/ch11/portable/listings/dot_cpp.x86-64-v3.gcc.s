# GCC 16.2.0, x86-64-v3
# g++ -std=c++20 -O2 -march=x86-64-v3 -S -masm=intel cpp/dot.cc
dot_cpp:
    vpxor   xmm1, xmm1, xmm1
    cmp     rdx, 7
    jle     .L2
    sub     rdx, 8
    xor     eax, eax
    and     rdx, -8
    add     rdx, 8
.L3:
    vmovdqu ymm0, YMMWORD PTR [rsi+rax*4]
    vmulps  ymm0, ymm0, YMMWORD PTR [rdi+rax*4]
    add     rax, 8
    vaddps  ymm1, ymm1, ymm0
    cmp     rax, rdx
    jne     .L3
.L2:
    vxorps  xmm3, xmm3, xmm3
    vshufps xmm0, xmm1, xmm1, 255
    vaddss  xmm2, xmm1, xmm3
    vshufps xmm3, xmm1, xmm1, 85
    vaddss  xmm3, xmm3, xmm2
    vunpckhps xmm2, xmm1, xmm1
    vextractf128 xmm1, ymm1, 0x1
    vaddss  xmm2, xmm2, xmm3
    vaddss  xmm0, xmm0, xmm2
    vshufps xmm2, xmm1, xmm1, 85
    vaddss  xmm0, xmm1, xmm0
    vaddss  xmm2, xmm2, xmm0
    vunpckhps xmm0, xmm1, xmm1
    vshufps xmm1, xmm1, xmm1, 255
    vaddss  xmm0, xmm0, xmm2
    vaddss  xmm0, xmm0, xmm1
    vzeroupper
    ret
