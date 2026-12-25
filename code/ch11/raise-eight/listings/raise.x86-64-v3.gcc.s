# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/raise.c
raise:
    vmovd   xmm0, esi
    vpbroadcastd ymm0, xmm0
    vpaddd  ymm0, ymm0, YMMWORD PTR [rdi]
    vmovdqu YMMWORD PTR [rdi], ymm0
    vzeroupper
    ret
