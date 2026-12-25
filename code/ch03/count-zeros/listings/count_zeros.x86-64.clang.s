# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/zeros.c
count_zeros:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB0_3
    xor     ecx, ecx
.LBB0_2:
    cmp     dword ptr [rdi + 4*rcx], 1
    adc     rax, 0
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
