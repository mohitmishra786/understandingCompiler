# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
sum_while:
    test    rsi, rsi
    jle     .L10
    lea     rcx, [rdi+rsi*4]
    xor     eax, eax
.L9:
    movsxd  rdx, DWORD PTR [rdi]
    add     rdi, 4
    add     rax, rdx
    cmp     rdi, rcx
    jne     .L9
    ret
.L10:
    xor     eax, eax
    ret
