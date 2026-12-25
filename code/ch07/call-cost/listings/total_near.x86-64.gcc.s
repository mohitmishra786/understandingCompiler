# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/total.c
total_near:
    test    rsi, rsi
    jle     .L11
    lea     rsi, [rdi+rsi*4]
    xor     ecx, ecx
.L10:
    movsxd  rax, DWORD PTR [rdi]
    mov     edx, 100
    cmp     eax, edx
    cmovg   rax, rdx
    add     rdi, 4
    add     rcx, rax
    cmp     rsi, rdi
    jne     .L10
    mov     rax, rcx
    ret
.L11:
    xor     ecx, ecx
    mov     rax, rcx
    ret
