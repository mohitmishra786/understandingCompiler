# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/sums.c
sum_array:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB1_3
    xor     ecx, ecx
.LBB1_2:
    add     rax, qword ptr [rdi + 8*rcx]
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB1_2
.LBB1_3:
    ret
