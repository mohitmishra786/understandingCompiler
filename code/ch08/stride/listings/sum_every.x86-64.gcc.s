# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/every.c
sum_every:
    mov     r8, rdx
    test    rsi, rsi
    jle     .L4
    xor     eax, eax
    xor     edx, edx
.L3:
    movsxd  rcx, DWORD PTR [rdi+rax*4]
    add     rax, r8
    add     rdx, rcx
    cmp     rsi, rax
    jg      .L3
    mov     rax, rdx
    ret
.L4:
    xor     edx, edx
    mov     rax, rdx
    ret
