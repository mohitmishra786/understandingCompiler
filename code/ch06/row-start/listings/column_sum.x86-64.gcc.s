# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/column.c
column_sum:
    mov     r8, rsi
    test    rsi, rsi
    jle     .L4
    sal     rdx, 2
    lea     rcx, [rdi+rcx*4]
    xor     eax, eax
    xor     esi, esi
.L3:
    movsxd  rdi, DWORD PTR [rcx]
    add     rax, 1
    add     rcx, rdx
    add     rsi, rdi
    cmp     r8, rax
    jne     .L3
    mov     rax, rsi
    ret
.L4:
    xor     esi, esi
    mov     rax, rsi
    ret
