# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/normalize.c
divide_plain:
    test    edx, edx
    jle     .LBB1_3
    mov     eax, edx
    xor     ecx, ecx
.LBB1_2:
    movss   xmm0, dword ptr [rdi + 4*rcx]
    divss   xmm0, dword ptr [rsi]
    movss   dword ptr [rdi + 4*rcx], xmm0
    inc     rcx
    cmp     rax, rcx
    jne     .LBB1_2
.LBB1_3:
    ret
