# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/add.c
add:
    test    rcx, rcx
    jle     .LBB0_3
    xor     eax, eax
.LBB0_2:
    movss   xmm0, dword ptr [rsi + 4*rax]
    addss   xmm0, dword ptr [rdx + 4*rax]
    movss   dword ptr [rdi + 4*rax], xmm0
    inc     rax
    cmp     rcx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
