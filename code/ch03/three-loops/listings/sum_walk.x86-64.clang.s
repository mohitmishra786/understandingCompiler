# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/loops.c
sum_walk:
    test    rsi, rsi
    jle     .LBB2_1
    lea     rcx, [rdi + 4*rsi]
    xor     eax, eax
.LBB2_4:
    movsxd  rdx, dword ptr [rdi]
    add     rax, rdx
    add     rdi, 4
    cmp     rdi, rcx
    jb      .LBB2_4
    ret
.LBB2_1:
    xor     eax, eax
    ret
