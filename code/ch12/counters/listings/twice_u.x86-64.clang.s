# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/twice.c
twice_u:
    cmp     esi, edx
    ja      .LBB1_3
.LBB1_1:
    mov     eax, esi
    shl     dword ptr [rdi + 4*rax]
    inc     esi
    cmp     esi, edx
    jbe     .LBB1_1
.LBB1_3:
    ret
