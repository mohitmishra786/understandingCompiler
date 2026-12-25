# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/twice.c
twice:
    cmp     esi, edx
    jg      .L1
    movsxd  rcx, esi
    sub     edx, esi
    add     rdx, rcx
    lea     rax, [rdi+rcx*4]
    lea     rdx, [rdi+4+rdx*4]
    mov     rcx, rdx
    sub     rcx, rax
    and     ecx, 4
    je      .L3
    sal     DWORD PTR [rax]
    add     rax, 4
    cmp     rax, rdx
    je      .L11
.L3:
    sal     DWORD PTR [rax]
    sal     DWORD PTR [rax+4]
    add     rax, 8
    cmp     rax, rdx
    jne     .L3
.L1:
    ret
.L11:
    ret
