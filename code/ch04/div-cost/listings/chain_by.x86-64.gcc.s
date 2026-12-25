# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/cost.c
chain_by:
    mov     eax, edi
    mov     rdi, rdx
    test    rdx, rdx
    jle     .L2
    xor     ecx, ecx
.L3:
    xor     edx, edx
    add     rcx, 1
    div     esi
    sub     eax, 294967296
    cmp     rdi, rcx
    jne     .L3
.L2:
    ret
