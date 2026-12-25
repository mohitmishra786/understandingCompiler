# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -fno-tree-vectorize -S -masm=intel c/scan.c
sum_steps.constprop.0:
    xor     edx, edx
    test    rsi, rsi
    jle     .L1
    xor     eax, eax
.L3:
    movsxd  rcx, DWORD PTR [rdi+rax*4]
    add     rax, 3
    add     rdx, rcx
    cmp     rax, rsi
    jl      .L3
.L1:
    mov     rax, rdx
    ret
