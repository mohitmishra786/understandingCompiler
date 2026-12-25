# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/orders.c
open_cents:
    test    rsi, rsi
    jle     .L5
    sal     rsi, 4
    xor     eax, eax
    add     rsi, rdi
.L4:
    mov     edx, DWORD PTR [rdi+12]
    test    edx, edx
    jne     .L3
    movsxd  rdx, DWORD PTR [rdi+8]
    add     rax, rdx
.L3:
    add     rdi, 16
    cmp     rdi, rsi
    jne     .L4
    ret
.L5:
    xor     eax, eax
    ret
