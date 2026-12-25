# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -ffinite-math-only -fno-signed-zeros \
#   -march=x86-64-v3 -S -masm=intel c/swim.c
swim:
    test    edx, edx
    jle     .LBB0_1
    mov     eax, edx
    cmp     edx, 4
    jae     .LBB0_4
    vxorps  xmm0, xmm0, xmm0
    xor     ecx, ecx
    jmp     .LBB0_13
.LBB0_1:
    vxorps  xmm0, xmm0, xmm0
    ret
.LBB0_4:
    cmp     edx, 32
    jae     .LBB0_6
    vxorps  xmm0, xmm0, xmm0
    xor     ecx, ecx
    jmp     .LBB0_10
.LBB0_6:
    mov     ecx, eax
    and     ecx, 2147483616
    mov     edx, eax
    shr     edx, 5
    and     edx, 67108863
    shl     rdx, 7
    vxorps  xmm0, xmm0, xmm0
    xor     r8d, r8d
    vbroadcastss ymm1, dword ptr [rip + .LCPI0_0]
    vxorps  xmm2, xmm2, xmm2
    vxorps  xmm3, xmm3, xmm3
    vxorps  xmm4, xmm4, xmm4
.LBB0_7:
    vmovups ymm5, ymmword ptr [rdi + r8]
    vmovups ymm6, ymmword ptr [rdi + r8 + 32]
    vmovups ymm7, ymmword ptr [rdi + r8 + 64]
    vmovups ymm8, ymmword ptr [rdi + r8 + 96]
    vfmadd213ps ymm5, ymm1, ymmword ptr [rsi + r8]
    vmaxps  ymm0, ymm5, ymm0
    vfmadd213ps ymm6, ymm1, ymmword ptr [rsi + r8 + 32]
    vmaxps  ymm2, ymm6, ymm2
    vfmadd213ps ymm7, ymm1, ymmword ptr [rsi + r8 + 64]
    vfmadd213ps ymm8, ymm1, ymmword ptr [rsi + r8 + 96]
    vmaxps  ymm3, ymm7, ymm3
    vmaxps  ymm4, ymm8, ymm4
    sub     r8, -128
    cmp     rdx, r8
    jne     .LBB0_7
    vmaxps  ymm0, ymm0, ymm2
    vmaxps  ymm1, ymm3, ymm4
    vmaxps  ymm0, ymm0, ymm1
    vextractf128 xmm1, ymm0, 1
    vmaxps  xmm0, xmm0, xmm1
    vshufpd xmm1, xmm0, xmm0, 1
    vmaxps  xmm0, xmm0, xmm1
    vmovshdup xmm1, xmm0
    vmaxss  xmm0, xmm0, xmm1
    cmp     ecx, eax
    je      .LBB0_15
    test    al, 28
    je      .LBB0_13
.LBB0_10:
    mov     rdx, rcx
    mov     ecx, eax
    and     ecx, 2147483644
    vbroadcastss xmm0, xmm0
    vbroadcastss xmm1, dword ptr [rip + .LCPI0_0]
.LBB0_11:
    vmovups xmm2, xmmword ptr [rdi + 4*rdx]
    vfmadd213ps xmm2, xmm1, xmmword ptr [rsi + 4*rdx]
    vmaxps  xmm0, xmm2, xmm0
    add     rdx, 4
    cmp     rcx, rdx
    jne     .LBB0_11
    vshufpd xmm1, xmm0, xmm0, 1
    vmaxps  xmm0, xmm0, xmm1
    vmovshdup xmm1, xmm0
    vmaxss  xmm0, xmm0, xmm1
    cmp     ecx, eax
    je      .LBB0_15
.LBB0_13:
    vmovss  xmm1, dword ptr [rip + .LCPI0_0]
.LBB0_14:
    vmovss  xmm2, dword ptr [rdi + 4*rcx]
    vfmadd213ss xmm2, xmm1, dword ptr [rsi + 4*rcx]
    vmaxss  xmm0, xmm2, xmm0
    inc     rcx
    cmp     rax, rcx
    jne     .LBB0_14
.LBB0_15:
    vzeroupper
    ret
.LCPI0_0:
    .long   0x42480000
