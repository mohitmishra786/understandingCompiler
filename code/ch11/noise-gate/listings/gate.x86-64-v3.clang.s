# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -fno-unroll-loops -march=x86-64-v3 -S -masm=intel \
#   c/gate.c
gate:
    test    rsi, rsi
    jle     .LBB0_9
    cmp     rsi, 8
    jae     .LBB0_3
    xor     eax, eax
    jmp     .LBB0_6
.LBB0_3:
    movabs  rax, 9223372036854775800
    and     rax, rsi
    vmovd   xmm0, edx
    vpbroadcastd ymm0, xmm0
    xor     ecx, ecx
.LBB0_4:
    vmovdqu ymm1, ymmword ptr [rdi + 4*rcx]
    vpcmpgtd ymm2, ymm0, ymm1
    vpsrad  ymm3, ymm1, 31
    vpsrld  ymm3, ymm3, 30
    vpaddd  ymm1, ymm1, ymm3
    vpsrad  ymm1, ymm1, 2
    vpmaskmovd ymmword ptr [rdi + 4*rcx], ymm2, ymm1
    add     rcx, 8
    cmp     rax, rcx
    jne     .LBB0_4
.LBB0_5:
    cmp     rsi, rax
    je      .LBB0_9
.LBB0_6:
    mov     ecx, dword ptr [rdi + 4*rax]
    cmp     ecx, edx
    jge     .LBB0_8
    lea     r8d, [rcx + 3]
    test    ecx, ecx
    cmovns  r8d, ecx
    sar     r8d, 2
    mov     dword ptr [rdi + 4*rax], r8d
.LBB0_8:
    inc     rax
    jmp     .LBB0_5
.LBB0_9:
    vzeroupper
    ret
