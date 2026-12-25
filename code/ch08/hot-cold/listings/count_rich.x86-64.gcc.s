# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/customers.c
count_rich:
    mov     ecx, edx
    test    rsi, rsi
    jle     .L4
    sal     rsi, 7
    xor     eax, eax
    add     rsi, rdi
.L3:
    xor     edx, edx
    cmp     DWORD PTR [rdi+4], ecx
    setge   dl
    sub     rdi, -128
    add     rax, rdx
    cmp     rsi, rdi
    jne     .L3
    ret
.L4:
    xor     eax, eax
    ret
