# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -mavxvnni -fno-unroll-loops -S -masm=intel \
#   c/dot.c
dot_bytes:
    test    rdx, rdx
    jle     .LBB0_1
    cmp     rdx, 8
    jae     .LBB0_5
    xor     ecx, ecx
    xor     eax, eax
    jmp     .LBB0_4
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_5:
    movabs  rcx, 9223372036854775800
    and     rcx, rdx
    vpxor   xmm0, xmm0, xmm0
    xor     eax, eax
.LBB0_6:
    vpmovzxbd ymm1, qword ptr [rdi + rax]
    vpmovsxbd ymm2, qword ptr [rsi + rax]
    {vex}   vpdpwssd ymm0, ymm2, ymm1
    add     rax, 8
    cmp     rcx, rax
    jne     .LBB0_6
    vextracti128 xmm1, ymm0, 1
    vpaddd  xmm0, xmm0, xmm1
    vpshufd xmm1, xmm0, 238
    vpaddd  xmm0, xmm0, xmm1
    vpshufd xmm1, xmm0, 85
    vpaddd  xmm0, xmm0, xmm1
    vmovd   eax, xmm0
    jmp     .LBB0_8
.LBB0_4:
    movzx   r8d, byte ptr [rdi + rcx]
    movsx   r9d, byte ptr [rsi + rcx]
    imul    r9d, r8d
    add     eax, r9d
    inc     rcx
.LBB0_8:
    cmp     rdx, rcx
    jne     .LBB0_4
    vzeroupper
    ret
