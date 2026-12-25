# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
sum_do:
    xor     eax, eax
    xor     edx, edx
.L18:
    movsxd  rcx, DWORD PTR [rdi+rax*4]
    add     rax, 1
    add     rdx, rcx
    cmp     rax, rsi
    jl      .L18
    mov     rax, rdx
    ret
