# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
sum_floats:
    test    esi, esi
    jle     .LBB5_1
    mov     edx, esi
    mov     eax, edx
    and     eax, 7
    cmp     esi, 8
    jae     .LBB5_8
    xorps   xmm0, xmm0
    xor     ecx, ecx
    jmp     .LBB5_5
.LBB5_1:
    xorps   xmm0, xmm0
    ret
.LBB5_8:
    and     edx, 2147483640
    xorps   xmm0, xmm0
    xor     ecx, ecx
.LBB5_9:
    addss   xmm0, dword ptr [rdi + 4*rcx]
    addss   xmm0, dword ptr [rdi + 4*rcx + 4]
    addss   xmm0, dword ptr [rdi + 4*rcx + 8]
    addss   xmm0, dword ptr [rdi + 4*rcx + 12]
    addss   xmm0, dword ptr [rdi + 4*rcx + 16]
    addss   xmm0, dword ptr [rdi + 4*rcx + 20]
    addss   xmm0, dword ptr [rdi + 4*rcx + 24]
    addss   xmm0, dword ptr [rdi + 4*rcx + 28]
    add     rcx, 8
    cmp     rdx, rcx
    jne     .LBB5_9
    test    rax, rax
    je      .LBB5_7
.LBB5_5:
    lea     rcx, [rdi + 4*rcx]
    xor     edx, edx
.LBB5_6:
    addss   xmm0, dword ptr [rcx + 4*rdx]
    inc     rdx
    cmp     rax, rdx
    jne     .LBB5_6
.LBB5_7:
    ret
