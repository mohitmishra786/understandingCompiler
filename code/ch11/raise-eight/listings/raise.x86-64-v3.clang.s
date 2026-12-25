# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/raise.c
raise:
    vmovd   xmm0, esi
    vpbroadcastd ymm0, xmm0
    vpaddd  ymm0, ymm0, ymmword ptr [rdi]
    vmovdqu ymmword ptr [rdi], ymm0
    vzeroupper
    ret
