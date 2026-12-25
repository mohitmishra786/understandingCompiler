# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/lines.c
scaled_sum:
    test    rsi, rsi
    jle     .L4
    movsxd  rdx, edx
    lea     rsi, [rdi+rsi*4]
    lea     rcx, [rdx+rdx*4]
    xor     edx, edx
    add     rcx, rcx
.L3:
    movsxd  rax, DWORD PTR [rdi]
    add     rdi, 4
    add     rax, rcx
    add     rdx, rax
    cmp     rsi, rdi
    jne     .L3
    mov     rax, rdx
    ret
.L4:
    xor     edx, edx
    mov     rax, rdx
    ret
