# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/warmer.c
warmer:
    test    rsi, rsi
    jle     .L1
    lea     rax, [rdi+rsi*4]
    and     esi, 1
    je      .L3
    add     DWORD PTR [rdi], edx
    add     rdi, 4
    cmp     rdi, rax
    je      .L11
.L3:
    add     DWORD PTR [rdi], edx
    add     DWORD PTR [rdi+4], edx
    add     rdi, 8
    cmp     rdi, rax
    jne     .L3
.L1:
    ret
.L11:
    ret
