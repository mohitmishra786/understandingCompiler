# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-unroll-loops -S \
#   -masm=intel three.c
second:
    test    rsi, rsi
    jle     .L6
    lea     rcx, [rdi+rsi*4]
    xor     eax, eax
.L5:
    movsxd  rdx, DWORD PTR [rdi]
    cmp     eax, edx
    cmovg   rax, rdx
    add     rdi, 4
    cmp     rcx, rdi
    jne     .L5
    ret
.L6:
    xor     eax, eax
    ret
