# Clang 23.1.8, x86-64-v3
# clang++ -std=c++20 -O2 -march=x86-64-v3 -S -masm=intel cpp/dot.cc
dot_cpp:
    vxorps  xmm0, xmm0, xmm0
    cmp     rdx, 8
    jl      .LBB0_6
    add     rdx, -8
    mov     r8, rdx
    shr     r8, 3
    inc     r8
    mov     eax, r8d
    and     eax, 7
    cmp     rdx, 56
    jae     .LBB0_7
    mov     edx, 8
    xor     ecx, ecx
    jmp     .LBB0_5
.LBB0_7:
    and     r8, -8
    xor     ecx, ecx
.LBB0_8:
    vmovups ymm1, ymmword ptr [rdi + 4*rcx]
    vmovups ymm2, ymmword ptr [rdi + 4*rcx + 32]
    vmovups ymm3, ymmword ptr [rdi + 4*rcx + 64]
    vmovups ymm4, ymmword ptr [rdi + 4*rcx + 96]
    vfmadd231ps ymm0, ymm1, ymmword ptr [rsi + 4*rcx]
    vfmadd231ps ymm0, ymm2, ymmword ptr [rsi + 4*rcx + 32]
    vfmadd231ps ymm0, ymm3, ymmword ptr [rsi + 4*rcx + 64]
    vfmadd231ps ymm0, ymm4, ymmword ptr [rsi + 4*rcx + 96]
    vmovups ymm1, ymmword ptr [rdi + 4*rcx + 128]
    vfmadd132ps ymm1, ymm0, ymmword ptr [rsi + 4*rcx + 128]
    vmovups ymm0, ymmword ptr [rdi + 4*rcx + 160]
    vfmadd132ps ymm0, ymm1, ymmword ptr [rsi + 4*rcx + 160]
    vmovups ymm1, ymmword ptr [rdi + 4*rcx + 192]
    vfmadd132ps ymm1, ymm0, ymmword ptr [rsi + 4*rcx + 192]
    vmovups ymm0, ymmword ptr [rdi + 4*rcx + 224]
    vfmadd132ps ymm0, ymm1, ymmword ptr [rsi + 4*rcx + 224]
    add     rcx, 64
    add     r8, -8
    jne     .LBB0_8
    test    rax, rax
    je      .LBB0_6
    lea     rdx, [rcx + 8]
.LBB0_5:
    vmovups ymm1, ymmword ptr [rdi + 4*rcx]
    vfmadd231ps ymm0, ymm1, ymmword ptr [rsi + 4*rcx]
    mov     rcx, rdx
    add     rdx, 8
    dec     rax
    jne     .LBB0_5
.LBB0_6:
    vmovshdup xmm1, xmm0
    vshufpd xmm2, xmm0, xmm0, 1
    vshufps xmm3, xmm0, xmm0, 255
    vextractf128 xmm4, ymm0, 1
    vxorps  xmm5, xmm5, xmm5
    vaddss  xmm0, xmm0, xmm5
    vaddss  xmm0, xmm0, xmm1
    vaddss  xmm0, xmm0, xmm2
    vaddss  xmm0, xmm0, xmm3
    vaddss  xmm0, xmm0, xmm4
    vmovshdup xmm1, xmm4
    vaddss  xmm0, xmm0, xmm1
    vshufpd xmm1, xmm4, xmm4, 1
    vaddss  xmm0, xmm0, xmm1
    vshufps xmm1, xmm4, xmm4, 255
    vaddss  xmm0, xmm0, xmm1
    vzeroupper
    ret
