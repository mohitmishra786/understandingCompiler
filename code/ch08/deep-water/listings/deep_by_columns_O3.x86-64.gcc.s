# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -fno-tree-vectorize -S -masm=intel c/sea.c
deep_by_columns:
    mov     r8, rdi
    xor     edx, edx
    mov     edi, esi
    lea     rsi, [r8+10000]
    add     r8, 25010000
.L8:
    lea     rax, [rsi-10000]
.L9:
    xor     ecx, ecx
    cmp     DWORD PTR [rax], edi
    setg    cl
    add     rax, 4
    add     rdx, rcx
    cmp     rax, rsi
    jne     .L9
    lea     rsi, [rax+10000]
    cmp     r8, rsi
    jne     .L8
    mov     rax, rdx
    ret
