# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/limit.c
limit_one:
    test    rsi, rsi
    jle     .L1
    lea     rax, [rdi+rsi*4]
.L4:
    cmp     DWORD PTR [rdi], edx
    jle     .L3
    mov     DWORD PTR [rdi], edx
.L3:
    add     rdi, 4
    cmp     rdi, rax
    jne     .L4
.L1:
    ret
