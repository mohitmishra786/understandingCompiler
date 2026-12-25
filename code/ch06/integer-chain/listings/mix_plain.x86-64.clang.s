# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -S -masm=intel c/keys.c
mix:
    test    rsi, rsi
    jle     .LBB0_1
    mov     ecx, esi
    and     ecx, 3
    cmp     rsi, 4
    jae     .LBB0_8
    mov     eax, 1
    xor     edx, edx
    jmp     .LBB0_5
.LBB0_1:
    mov     eax, 1
    ret
.LBB0_8:
    movabs  rax, 9223372036854775804
    and     rsi, rax
    mov     eax, 1
    xor     edx, edx
.LBB0_9:
    mov     r8d, dword ptr [rdi + 4*rdx]
    mov     r9d, dword ptr [rdi + 4*rdx + 4]
    or      r8d, 1
    imul    eax, r8d
    or      r9d, 1
    mov     r8d, dword ptr [rdi + 4*rdx + 8]
    or      r8d, 1
    imul    r8d, r9d
    imul    r8d, eax
    mov     eax, dword ptr [rdi + 4*rdx + 12]
    or      eax, 1
    imul    eax, r8d
    add     rdx, 4
    cmp     rsi, rdx
    jne     .LBB0_9
    test    rcx, rcx
    je      .LBB0_7
.LBB0_5:
    lea     rdx, [rdi + 4*rdx]
    xor     esi, esi
.LBB0_6:
    mov     edi, dword ptr [rdx + 4*rsi]
    or      edi, 1
    imul    eax, edi
    inc     rsi
    cmp     rcx, rsi
    jne     .LBB0_6
.LBB0_7:
    ret
