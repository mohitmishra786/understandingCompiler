# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/loops.c
sum_walk:
    lea     rcx, [rdi+rsi*4]
    xor     eax, eax
    cmp     rdi, rcx
    jnb     .L15
.L14:
    movsxd  rdx, DWORD PTR [rdi]
    add     rdi, 4
    add     rax, rdx
    cmp     rdi, rcx
    jb      .L14
    ret
.L15:
    ret
