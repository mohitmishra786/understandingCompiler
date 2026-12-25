# Clang 23.1.8, x86-64
# clang -std=c17 -Oz -S -masm=intel c/sunny.c
sunny:
    xor     ecx, ecx
    test    esi, esi
    cmovle  esi, ecx
    xor     edx, edx
    xor     eax, eax
.LBB0_1:
    cmp     rsi, rdx
    je      .LBB0_2
    mov     r8d, dword ptr [rdi + 4*rdx]
    cmp     r8d, 61
    cmovl   r8d, ecx
    add     eax, r8d
    inc     rdx
    jmp     .LBB0_1
.LBB0_2:
    ret
