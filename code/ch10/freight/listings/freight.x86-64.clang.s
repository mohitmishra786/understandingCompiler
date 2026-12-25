# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/freight.c
freight:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB0_3
    xor     ecx, ecx
.LBB0_2:
    movsxd  r8, dword ptr [rdi + 4*rcx]
    cmp     r8d, edx
    lea     r9, [r8 + 2*r8]
    cmovle  r9, r8
    add     rax, r9
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
