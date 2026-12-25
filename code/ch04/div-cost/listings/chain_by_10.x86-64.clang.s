# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/cost.c
chain_by_10:
    mov     eax, edi
    test    rsi, rsi
    jle     .LBB1_7
    mov     ecx, esi
    and     ecx, 3
    cmp     rsi, 4
    jb      .LBB1_5
    movabs  rdx, 9223372036854775804
    and     rsi, rdx
    mov     edx, 3435973837
.LBB1_3:
    mov     eax, eax
    imul    rax, rdx
    shr     rax, 35
    add     eax, -294967296
    imul    rax, rdx
    shr     rax, 35
    add     eax, -294967296
    imul    rax, rdx
    shr     rax, 35
    add     eax, -294967296
    imul    rax, rdx
    shr     rax, 35
    add     eax, -294967296
    add     rsi, -4
    jne     .LBB1_3
    test    rcx, rcx
    je      .LBB1_7
.LBB1_5:
    mov     edx, 3435973837
.LBB1_6:
    mov     eax, eax
    imul    rax, rdx
    shr     rax, 35
    add     eax, -294967296
    dec     rcx
    jne     .LBB1_6
.LBB1_7:
    ret
