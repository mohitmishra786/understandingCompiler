# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/digits.c
digit_sum:
    xor     eax, eax
    cmp     edi, 10
    jae     .LBB0_2
    mov     edx, edi
    add     eax, edx
    ret
.LBB0_2:
    xor     eax, eax
    mov     ecx, 3435973837
.LBB0_3:
    mov     edx, edi
    imul    rdx, rcx
    shr     rdx, 35
    lea     esi, [rdx + rdx]
    lea     esi, [rsi + 4*rsi]
    mov     r8d, edi
    sub     r8d, esi
    add     eax, r8d
    cmp     edi, 99
    mov     edi, edx
    ja      .LBB0_3
    add     eax, edx
    ret
