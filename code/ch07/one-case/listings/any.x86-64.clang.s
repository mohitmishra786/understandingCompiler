# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fare.c
any:
    test    edi, edi
    je      .LBB1_1
    cmp     edi, 1
    jne     .LBB1_4
    movsxd  rax, esi
    imul    rax, rax, 1717986919
    mov     rcx, rax
    sar     rcx, 34
    shr     rax, 63
    add     eax, ecx
    add     eax, 2
    ret
.LBB1_1:
    mov     eax, 3
    ret
.LBB1_4:
    lea     eax, [2*rsi + 4]
    ret
