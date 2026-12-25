# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/load.c
sum_words:
    mov     rcx, rdx
    test    rsi, rsi
    jle     .L4
    xor     eax, eax
    xor     edx, edx
.L3:
    add     rax, 1
    add     rdx, QWORD PTR [rdi]
    add     rdi, rcx
    cmp     rsi, rax
    jne     .L3
    mov     rax, rdx
    ret
.L4:
    xor     edx, edx
    mov     rax, rdx
    ret
