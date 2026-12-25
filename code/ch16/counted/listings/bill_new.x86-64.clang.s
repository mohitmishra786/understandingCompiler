# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill_new:
    test    esi, esi
    jle     .LBB1_1
    cmp     esi, 1
    jne     .LBB1_8
    xor     eax, eax
    xor     edx, edx
    xor     ecx, ecx
    jmp     .LBB1_5
.LBB1_1:
    xor     eax, eax
    ret
.LBB1_8:
    mov     esi, esi
    mov     r8d, esi
    and     r8d, 2147483646
    lea     r9, [rdi + 20]
    xor     eax, eax
    xor     edx, edx
    xor     ecx, ecx
.LBB1_9:
    mov     r10d, dword ptr [r9 - 16]
    imul    r10d, dword ptr [r9 - 20]
    mov     r11d, ecx
    add     r11d, r10d
    xor     ecx, ecx
    cmp     dword ptr [r9 - 12], 2001
    setge   cl
    mov     r10d, edx
    add     r10d, ecx
    mov     ecx, dword ptr [r9 - 4]
    imul    ecx, dword ptr [r9 - 8]
    add     ecx, r11d
    xor     edx, edx
    cmp     dword ptr [r9], 2001
    setge   dl
    add     edx, r10d
    add     rax, 2
    add     r9, 24
    cmp     r8, rax
    jne     .LBB1_9
    test    sil, 1
    je      .LBB1_6
.LBB1_5:
    mov     esi, ecx
    mov     r8d, edx
    lea     rax, [rax + 2*rax]
    mov     ecx, dword ptr [rdi + 4*rax + 4]
    imul    ecx, dword ptr [rdi + 4*rax]
    add     ecx, esi
    xor     edx, edx
    cmp     dword ptr [rdi + 4*rax + 8], 2001
    setge   dl
    add     edx, r8d
.LBB1_6:
    imul    eax, edx, 590
    add     eax, ecx
    ret
