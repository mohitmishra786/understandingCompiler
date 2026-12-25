# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/customers.c
count_rich_split:
    mov     ecx, edx
    test    rsi, rsi
    jle     .L10
    add     rdi, 4
    xor     eax, eax
    lea     rsi, [rdi+rsi*8]
.L9:
    xor     edx, edx
    cmp     DWORD PTR [rdi], ecx
    setge   dl
    add     rdi, 8
    add     rax, rdx
    cmp     rdi, rsi
    jne     .L9
    ret
.L10:
    xor     eax, eax
    ret
