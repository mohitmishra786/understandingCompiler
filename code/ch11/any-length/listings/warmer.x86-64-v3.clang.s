# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -fno-unroll-loops -march=x86-64-v3 -S -masm=intel \
#   c/warmer.c
warmer:
    test    rsi, rsi
    jle     .LBB0_7
    cmp     rsi, 8
    jae     .LBB0_4
    xor     eax, eax
    jmp     .LBB0_3
.LBB0_4:
    movabs  rax, 9223372036854775800
    and     rax, rsi
    vmovd   xmm0, edx
    vpbroadcastd ymm0, xmm0
    xor     ecx, ecx
.LBB0_5:
    vpaddd  ymm1, ymm0, ymmword ptr [rdi + 4*rcx]
    vmovdqu ymmword ptr [rdi + 4*rcx], ymm1
    add     rcx, 8
    cmp     rax, rcx
    jne     .LBB0_5
    jmp     .LBB0_6
.LBB0_3:
    add     dword ptr [rdi + 4*rax], edx
    inc     rax
.LBB0_6:
    cmp     rsi, rax
    jne     .LBB0_3
.LBB0_7:
    vzeroupper
    ret
