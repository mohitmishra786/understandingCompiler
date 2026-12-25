# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/order.c
add_eighth:
    cmp     rsi, 9
    jl      .LBB2_6
    lea     rcx, [rsi - 8]
    mov     eax, 8
    cmp     rcx, 4
    jb      .LBB2_5
    mov     rdx, rcx
    and     rdx, -4
    lea     rax, [rdx + 8]
    xor     r8d, r8d
.LBB2_3:
    movdqu  xmm0, xmmword ptr [rdi + 4*r8]
    movdqu  xmm1, xmmword ptr [rdi + 4*r8 + 32]
    paddd   xmm1, xmm0
    movdqu  xmmword ptr [rdi + 4*r8 + 32], xmm1
    add     r8, 4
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
    ret
