# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/sea.c
deep_by_columns:
    mov     r8, rdi
    xor     edx, edx
    mov     edi, esi
    lea     rsi, [r8+25000000]
    add     r8, 25010000
.L8:
    lea     rax, [rsi-25000000]
.L9:
    xor     ecx, ecx
    cmp     DWORD PTR [rax], edi
    setg    cl
    add     rax, 10000
    add     rdx, rcx
    cmp     rax, rsi
    jne     .L9
    lea     rsi, [rax+4]
    cmp     rsi, r8
    jne     .L8
    mov     rax, rdx
    ret
