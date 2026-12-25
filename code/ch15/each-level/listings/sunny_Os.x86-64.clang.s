# Clang 23.1.8, x86-64
# clang -std=c17 -Os -S -masm=intel c/sunny.c
sunny:
    test    esi, esi
    jle     .LBB0_1
    mov     ecx, esi
    xor     edx, edx
    xor     esi, esi
    xor     eax, eax
.LBB0_4:
    mov     r8d, dword ptr [rdi + 4*rsi]
    cmp     r8d, 61
    cmovl   r8d, edx
    add     eax, r8d
    inc     rsi
    cmp     rcx, rsi
    jne     .LBB0_4
    ret
.LBB0_1:
    xor     eax, eax
    ret
