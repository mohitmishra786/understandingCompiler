# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
digit_sum:
    xor     eax, eax
    cmp     edi, 10
    jge     .LBB8_2
    mov     edx, edi
    add     eax, edx
    ret
.LBB8_2:
    xor     eax, eax
    mov     ecx, 3435973837
.LBB8_3:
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
    ja      .LBB8_3
    add     eax, edx
    ret
