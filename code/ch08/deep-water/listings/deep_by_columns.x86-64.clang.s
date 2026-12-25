# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/sea.c
deep_by_columns:
    xor     eax, eax
    xor     ecx, ecx
.LBB1_1:
    xor     edx, edx
.LBB1_2:
    xor     r8d, r8d
    cmp     dword ptr [rdi + rdx], esi
    setg    r8b
    add     rax, r8
    add     rdx, 10000
    cmp     rdx, 25000000
    jne     .LBB1_2
    inc     rcx
    add     rdi, 4
    cmp     rcx, 2500
    jne     .LBB1_1
    ret
