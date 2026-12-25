# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/loops.c
sum_do:
    cmp     rsi, 2
    mov     ecx, 1
    cmovge  rcx, rsi
    xor     eax, eax
    xor     edx, edx
.LBB3_1:
    movsxd  rsi, dword ptr [rdi + 4*rdx]
    add     rax, rsi
    inc     rdx
    cmp     rcx, rdx
    jne     .LBB3_1
    ret
