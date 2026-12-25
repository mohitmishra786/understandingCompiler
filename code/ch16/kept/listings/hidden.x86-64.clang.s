# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/kept.c
hidden:
    test    edi, edi
    jle     .LBB2_5
    xor     eax, eax
    mov     ecx, 3435973837
    jmp     .LBB2_2
.LBB2_4:
    inc     eax
    cmp     eax, edi
    je      .LBB2_5
.LBB2_2:
    mov     esi, 271828
    mov     edx, 1
    cmp     esi, 10
    jb      .LBB2_4
.LBB2_3:
    mov     r8d, esi
    inc     edx
    mov     esi, esi
    imul    rsi, rcx
    shr     rsi, 35
    cmp     r8d, 99
    ja      .LBB2_3
    jmp     .LBB2_4
.LBB2_5:
    ret
