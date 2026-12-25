# Clang 23.1.8, x86-64-v4
# clang -std=c17 -O2 -fno-unroll-loops -march=x86-64-v4 -S -masm=intel \
#   c/order.c
add_eighth:
    cmp     rsi, 9
    jl      .LBB2_6
    lea     rcx, [rsi - 8]
    mov     eax, 8
    cmp     rcx, 8
    jb      .LBB2_5
    mov     rdx, rcx
    and     rdx, -8
    lea     rax, [rdx + 8]
    vmovdqu ymm0, ymmword ptr [rdi]
    xor     r8d, r8d
.LBB2_3:
    vpaddd  ymm0, ymm0, ymmword ptr [rdi + 4*r8 + 32]
    vmovdqu ymmword ptr [rdi + 4*r8 + 32], ymm0
    add     r8, 8
    cmp     rdx, r8
    jne     .LBB2_3
    cmp     rcx, rdx
    je      .LBB2_6
.LBB2_5:
    mov     ecx, dword ptr [rdi + 4*rax - 32]
    add     dword ptr [rdi + 4*rax], ecx
    inc     rax
    cmp     rsi, rax
    jne     .LBB2_5
.LBB2_6:
    vzeroupper
    ret
