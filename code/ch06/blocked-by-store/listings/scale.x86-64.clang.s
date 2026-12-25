# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/scale.c
scale:
    test    rsi, rsi
    jle     .LBB0_3
    xor     eax, eax
.LBB0_2:
    mov     ecx, dword ptr [rdi + 4*rax]
    imul    ecx, dword ptr [rdx]
    mov     dword ptr [rdi + 4*rax], ecx
    inc     rax
    cmp     rsi, rax
    jne     .LBB0_2
.LBB0_3:
    ret
