# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/freight.c
freight:
    mov     r8d, edx
    test    rsi, rsi
    jle     .L6
    lea     r9, [rdi+rsi*4]
    xor     eax, eax
.L5:
    movsxd  rcx, DWORD PTR [rdi]
    lea     rdx, [rcx+rcx*2]
    add     rdx, rax
    add     rax, rcx
    cmp     ecx, r8d
    cmovg   rax, rdx
    add     rdi, 4
    cmp     rdi, r9
    jne     .L5
    ret
.L6:
    xor     eax, eax
    ret
