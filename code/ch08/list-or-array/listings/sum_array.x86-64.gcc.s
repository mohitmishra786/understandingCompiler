# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/sums.c
sum_array:
    test    rsi, rsi
    jle     .L10
    lea     rdx, [rdi+rsi*8]
    xor     eax, eax
.L9:
    add     rax, QWORD PTR [rdi]
    add     rdi, 8
    cmp     rdi, rdx
    jne     .L9
    ret
.L10:
    xor     eax, eax
    ret
