# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/sea.c
deep_by_rows:
    xor     eax, eax
    xor     ecx, ecx
.LBB0_1:
    xor     edx, edx
.LBB0_2:
    xor     r8d, r8d
    cmp     dword ptr [rdi + 4*rdx], esi
    setg    r8b
    add     rax, r8
    inc     rdx
    cmp     rdx, 2500
    jne     .LBB0_2
    inc     rcx
    add     rdi, 10000
    cmp     rcx, 2500
    jne     .LBB0_1
    ret
