# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/digits.c
digit_sum_from:
    cmp     edi, 10
    jae     .LBB1_2
    mov     eax, edi
    add     eax, esi
    ret
.LBB1_2:
    mov     ecx, 3435973837
.LBB1_3:
    mov     eax, edi
    imul    rax, rcx
    shr     rax, 35
    lea     edx, [rax + rax]
    lea     edx, [rdx + 4*rdx]
    mov     r8d, edi
    sub     r8d, edx
    add     esi, r8d
    cmp     edi, 100
    mov     edi, eax
    jae     .LBB1_3
    add     eax, esi
    ret
