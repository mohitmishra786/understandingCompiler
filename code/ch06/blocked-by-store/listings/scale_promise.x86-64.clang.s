# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/scale.c
scale_promise:
    test    rsi, rsi
    jle     .LBB1_3
    mov     eax, dword ptr [rdx]
    xor     ecx, ecx
.LBB1_2:
    mov     edx, dword ptr [rdi + 4*rcx]
    imul    edx, eax
    mov     dword ptr [rdi + 4*rcx], edx
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB1_2
.LBB1_3:
    ret
