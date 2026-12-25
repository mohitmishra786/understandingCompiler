# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/cost.c
chain_by:
    mov     eax, edi
    test    rdx, rdx
    jle     .LBB0_6
    mov     rcx, rdx
    mov     edi, ecx
    and     edi, 3
    cmp     rdx, 4
    jb      .LBB0_5
    movabs  rdx, 9223372036854775804
    and     rcx, rdx
.LBB0_3:
    xor     edx, edx
    div     esi
    add     eax, -294967296
    xor     edx, edx
    div     esi
    add     eax, -294967296
    xor     edx, edx
    div     esi
    add     eax, -294967296
    xor     edx, edx
    div     esi
    add     eax, -294967296
    add     rcx, -4
    jne     .LBB0_3
    test    rdi, rdi
    je      .LBB0_6
.LBB0_5:
    xor     edx, edx
    div     esi
    add     eax, -294967296
    dec     rdi
    jne     .LBB0_5
.LBB0_6:
    ret
