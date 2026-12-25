# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/loops.c
sum_for:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB0_3
    xor     ecx, ecx
.LBB0_2:
    movsxd  rdx, dword ptr [rdi + 4*rcx]
    add     rax, rdx
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
