# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/add.c
add_four:
    cmp     rcx, 4
    jge     .LBB1_5
    xor     eax, eax
    jmp     .LBB1_2
.LBB1_5:
    xor     r8d, r8d
.LBB1_6:
    movss   xmm0, dword ptr [rsi + 4*r8]
    addss   xmm0, dword ptr [rdx + 4*r8]
    movss   dword ptr [rdi + 4*r8], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 4]
    addss   xmm0, dword ptr [rdx + 4*r8 + 4]
    movss   dword ptr [rdi + 4*r8 + 4], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 8]
    addss   xmm0, dword ptr [rdx + 4*r8 + 8]
    movss   dword ptr [rdi + 4*r8 + 8], xmm0
    movss   xmm0, dword ptr [rsi + 4*r8 + 12]
    addss   xmm0, dword ptr [rdx + 4*r8 + 12]
    movss   dword ptr [rdi + 4*r8 + 12], xmm0
    lea     rax, [r8 + 4]
    add     r8, 8
    cmp     r8, rcx
    mov     r8, rax
    jle     .LBB1_6
.LBB1_2:
    cmp     rax, rcx
    jge     .LBB1_4
.LBB1_3:
    movss   xmm0, dword ptr [rsi + 4*rax]
    addss   xmm0, dword ptr [rdx + 4*rax]
    movss   dword ptr [rdi + 4*rax], xmm0
    inc     rax
    cmp     rcx, rax
    jne     .LBB1_3
.LBB1_4:
    ret
