# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -fno-tree-vectorize -S -masm=intel c/scan.c
sum_steps.constprop.1:
    test    rsi, rsi
    jle     .L10
    lea     rcx, [rdi+rsi*4]
    xor     eax, eax
.L9:
    movsxd  rdx, DWORD PTR [rdi]
    add     rdi, 4
    add     rax, rdx
    cmp     rcx, rdi
    jne     .L9
    ret
.L10:
    xor     eax, eax
    ret
