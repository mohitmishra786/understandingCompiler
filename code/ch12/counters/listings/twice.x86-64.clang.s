# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/twice.c
twice:
    cmp     esi, edx
    jg      .LBB0_3
    movsxd  rax, esi
    lea     rax, [rdi + 4*rax]
    sub     edx, esi
    inc     edx
    xor     ecx, ecx
.LBB0_2:
    shl     dword ptr [rax + 4*rcx]
    inc     rcx
    cmp     edx, ecx
    jne     .LBB0_2
.LBB0_3:
    ret
