# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    test    esi, esi
    jle     .LBB0_1
    cmp     esi, 1
    jne     .LBB0_7
    xor     ecx, ecx
    xor     eax, eax
    jmp     .LBB0_5
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_7:
    mov     edx, esi
    mov     esi, edx
    and     esi, 2147483646
    lea     r8, [rdi + 20]
    xor     ecx, ecx
    xor     eax, eax
.LBB0_8:
    mov     r9d, dword ptr [r8 - 16]
    imul    r9d, dword ptr [r8 - 20]
    lea     r10d, [r9 + rax]
    cmp     dword ptr [r8 - 12], 2001
    lea     eax, [r9 + rax + 590]
    cmovl   eax, r10d
    mov     r9d, dword ptr [r8 - 4]
    imul    r9d, dword ptr [r8 - 8]
    cmp     dword ptr [r8], 2001
    lea     r10d, [r9 + rax]
    lea     eax, [r9 + rax + 590]
    cmovl   eax, r10d
    add     rcx, 2
    add     r8, 24
    cmp     rsi, rcx
    jne     .LBB0_8
    test    dl, 1
    je      .LBB0_6
.LBB0_5:
    lea     rcx, [rcx + 2*rcx]
    mov     edx, dword ptr [rdi + 4*rcx + 4]
    imul    edx, dword ptr [rdi + 4*rcx]
    cmp     dword ptr [rdi + 4*rcx + 8], 2001
    lea     ecx, [rdx + rax]
    lea     eax, [rdx + rax + 590]
    cmovl   eax, ecx
.LBB0_6:
    ret
