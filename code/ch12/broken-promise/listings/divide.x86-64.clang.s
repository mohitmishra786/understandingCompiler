# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/normalize.c
divide:
    test    edx, edx
    jle     .LBB0_3
    movss   xmm0, dword ptr [rsi]
    mov     eax, edx
    xor     ecx, ecx
.LBB0_2:
    movss   xmm1, dword ptr [rdi + 4*rcx]
    divss   xmm1, xmm0
    movss   dword ptr [rdi + 4*rcx], xmm1
    inc     rcx
    cmp     rax, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
