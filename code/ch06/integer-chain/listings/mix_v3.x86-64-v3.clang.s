# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/keys.c
mix:
    test    rsi, rsi
    jle     .LBB0_1
    cmp     rsi, 4
    jae     .LBB0_5
    mov     eax, 1
    xor     ecx, ecx
    jmp     .LBB0_4
.LBB0_1:
    mov     eax, 1
    ret
.LBB0_5:
    movabs  rdx, 9223372036854775776
    cmp     rsi, 32
    jae     .LBB0_7
    mov     eax, 1
    xor     ecx, ecx
    jmp     .LBB0_11
.LBB0_7:
    mov     rcx, rsi
    and     rcx, rdx
    vpbroadcastd ymm0, dword ptr [rip + .LCPI0_0]
    xor     eax, eax
    vmovdqa ymm1, ymm0
    vmovdqa ymm2, ymm0
    vmovdqa ymm3, ymm0
    vmovdqa ymm4, ymm0
.LBB0_8:
    vpor    ymm5, ymm0, ymmword ptr [rdi + 4*rax]
    vpmulld ymm1, ymm5, ymm1
    vpor    ymm5, ymm0, ymmword ptr [rdi + 4*rax + 32]
    vpmulld ymm2, ymm5, ymm2
    vpor    ymm5, ymm0, ymmword ptr [rdi + 4*rax + 64]
    vpmulld ymm3, ymm5, ymm3
    vpor    ymm5, ymm0, ymmword ptr [rdi + 4*rax + 96]
    vpmulld ymm4, ymm5, ymm4
    add     rax, 32
    cmp     rcx, rax
    jne     .LBB0_8
    vpmulld ymm0, ymm2, ymm1
    vpmulld ymm0, ymm3, ymm0
    vpmulld ymm0, ymm4, ymm0
    vextracti128 xmm1, ymm0, 1
    vpmulld xmm0, xmm0, xmm1
    vpshufd xmm1, xmm0, 238
    vpmulld xmm0, xmm0, xmm1
    vpshufd xmm1, xmm0, 85
    vpmulld xmm0, xmm0, xmm1
    vmovd   eax, xmm0
    cmp     rsi, rcx
    je      .LBB0_15
    test    sil, 28
    je      .LBB0_4
.LBB0_11:
    mov     r8, rcx
    add     rdx, 28
    mov     rcx, rdx
    and     rcx, rsi
    vpbroadcastd xmm0, dword ptr [rip + .LCPI0_0]
    vpinsrd xmm0, xmm0, eax, 0
    vpbroadcastd xmm1, dword ptr [rip + .LCPI0_0]
.LBB0_12:
    vpor    xmm2, xmm1, xmmword ptr [rdi + 4*r8]
    vpmulld xmm0, xmm2, xmm0
    add     r8, 4
    cmp     rcx, r8
    jne     .LBB0_12
    vpshufd xmm1, xmm0, 238
    vpmulld xmm0, xmm0, xmm1
    vpshufd xmm1, xmm0, 85
    vpmulld xmm0, xmm0, xmm1
    vmovd   eax, xmm0
    jmp     .LBB0_14
.LBB0_4:
    mov     edx, dword ptr [rdi + 4*rcx]
    or      edx, 1
    imul    eax, edx
    inc     rcx
.LBB0_14:
    cmp     rsi, rcx
    jne     .LBB0_4
.LBB0_15:
    vzeroupper
    ret
.LCPI0_0:
    .long   1
