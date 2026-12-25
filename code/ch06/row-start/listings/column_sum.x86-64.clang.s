# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/column.c
column_sum:
    test    rsi, rsi
    jle     .LBB0_1
    lea     rcx, [rdi + 4*rcx]
    shl     rdx, 2
    xor     eax, eax
.LBB0_4:
    movsxd  rdi, dword ptr [rcx]
    add     rax, rdi
    add     rcx, rdx
    dec     rsi
    jne     .LBB0_4
    ret
.LBB0_1:
    xor     eax, eax
    ret
