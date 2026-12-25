# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/dot.c
dot:
    xorps   xmm0, xmm0
    test    rdx, rdx
    jle     .LBB0_3
    xor     eax, eax
.LBB0_2:
    movss   xmm1, dword ptr [rdi + 4*rax]
    mulss   xmm1, dword ptr [rsi + 4*rax]
    addss   xmm0, xmm1
    inc     rax
    cmp     rdx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
