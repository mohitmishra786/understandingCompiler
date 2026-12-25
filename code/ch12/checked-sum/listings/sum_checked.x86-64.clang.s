# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sum.c
sum_checked:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB1_5
    xor     ecx, ecx
.LBB1_2:
    add     eax, dword ptr [rdi + 4*rcx]
    jo      .LBB1_3
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB1_2
.LBB1_5:
    mov     dword ptr [rdx], eax
    mov     al, 1
    ret
.LBB1_3:
    xor     eax, eax
    ret
