# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/zeros.c
count_zeros:
    test    rsi, rsi
    jle     .L5
    lea     rdx, [rdi+rsi*4]
    xor     eax, eax
.L4:
    cmp     DWORD PTR [rdi], 1
    adc     rax, 0
    add     rdi, 4
    cmp     rdi, rdx
    jne     .L4
    ret
.L5:
    xor     eax, eax
    ret
