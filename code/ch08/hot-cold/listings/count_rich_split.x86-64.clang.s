# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/customers.c
count_rich_split:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB1_3
    xor     ecx, ecx
.LBB1_2:
    xor     r8d, r8d
    cmp     dword ptr [rdi + 8*rcx + 4], edx
    setge   r8b
    add     rax, r8
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB1_2
.LBB1_3:
    ret
