# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
sum_for:
    test    rsi, rsi
    jle     .L4
    lea     rcx, [rdi+rsi*4]
    xor     eax, eax
.L3:
    movsxd  rdx, DWORD PTR [rdi]
    add     rdi, 4
    add     rax, rdx
    cmp     rdi, rcx
    jne     .L3
    ret
.L4:
    xor     eax, eax
    ret
