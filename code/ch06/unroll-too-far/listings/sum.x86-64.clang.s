# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/sum.c
sum:
    test    rsi, rsi
    jle     .LBB0_1
    mov     ecx, esi
    and     ecx, 3
    cmp     rsi, 4
    jae     .LBB0_8
    xor     edx, edx
    xor     eax, eax
    jmp     .LBB0_5
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_8:
    movabs  rax, 9223372036854775804
    and     rsi, rax
    xor     edx, edx
    xor     eax, eax
.LBB0_9:
    mov     r8d, eax
    shr     r8d, 3
    xor     r8d, dword ptr [rdi + 4*rdx]
    add     r8d, eax
    mov     eax, r8d
    shr     eax, 3
    xor     eax, dword ptr [rdi + 4*rdx + 4]
    add     eax, r8d
    mov     r8d, eax
    shr     r8d, 3
    xor     r8d, dword ptr [rdi + 4*rdx + 8]
    add     r8d, eax
    mov     eax, r8d
    shr     eax, 3
    xor     eax, dword ptr [rdi + 4*rdx + 12]
    add     eax, r8d
    add     rdx, 4
    cmp     rsi, rdx
    jne     .LBB0_9
    test    rcx, rcx
    je      .LBB0_7
.LBB0_5:
    lea     rdx, [rdi + 4*rdx]
    xor     esi, esi
.LBB0_6:
    mov     edi, eax
    shr     edi, 3
    xor     edi, dword ptr [rdx + 4*rsi]
    add     eax, edi
    inc     rsi
    cmp     rcx, rsi
    jne     .LBB0_6
.LBB0_7:
    ret
