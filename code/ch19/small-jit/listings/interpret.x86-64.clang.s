# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/interpret.c
interpret:
    mov     rax, rdx
    test    esi, esi
    jle     .LBB0_10
    cmp     esi, 1
    jne     .LBB0_11
    xor     ecx, ecx
    jmp     .LBB0_4
.LBB0_11:
    mov     edx, esi
    mov     esi, edx
    and     esi, 2147483646
    xor     ecx, ecx
    jmp     .LBB0_12
.LBB0_23:
    add     rax, r8
.LBB0_24:
    add     rcx, 2
    cmp     rsi, rcx
    je      .LBB0_3
.LBB0_12:
    movsxd  r8, dword ptr [rdi + 8*rcx + 4]
    movzx   r9d, byte ptr [rdi + 8*rcx]
    cmp     r9d, 42
    je      .LBB0_17
    cmp     r9d, 45
    je      .LBB0_16
    cmp     r9d, 43
    jne     .LBB0_18
    add     rax, r8
    jmp     .LBB0_18
.LBB0_16:
    sub     rax, r8
    jmp     .LBB0_18
.LBB0_17:
    imul    rax, r8
.LBB0_18:
    movsxd  r8, dword ptr [rdi + 8*rcx + 12]
    movzx   r9d, byte ptr [rdi + 8*rcx + 8]
    cmp     r9d, 45
    je      .LBB0_22
    cmp     r9d, 43
    je      .LBB0_23
    cmp     r9d, 42
    jne     .LBB0_24
    imul    rax, r8
    jmp     .LBB0_24
.LBB0_22:
    sub     rax, r8
    jmp     .LBB0_24
.LBB0_3:
    test    dl, 1
    je      .LBB0_10
.LBB0_4:
    movsxd  rdx, dword ptr [rdi + 8*rcx + 4]
    movzx   ecx, byte ptr [rdi + 8*rcx]
    cmp     ecx, 45
    je      .LBB0_8
    cmp     ecx, 43
    je      .LBB0_9
    cmp     ecx, 42
    jne     .LBB0_10
    imul    rax, rdx
    ret
.LBB0_9:
    add     rax, rdx
.LBB0_10:
    ret
.LBB0_8:
    sub     rax, rdx
    ret
