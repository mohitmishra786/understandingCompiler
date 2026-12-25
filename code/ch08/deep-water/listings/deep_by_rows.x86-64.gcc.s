# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/sea.c
deep_by_rows:
    mov     r8, rdi
    xor     edx, edx
    mov     edi, esi
    lea     rsi, [r8+10000]
    add     r8, 25010000
.L2:
    lea     rax, [rsi-10000]
.L3:
    xor     ecx, ecx
    cmp     DWORD PTR [rax], edi
    setg    cl
    add     rax, 4
    add     rdx, rcx
    cmp     rsi, rax
    jne     .L3
    add     rsi, 10000
    cmp     rsi, r8
    jne     .L2
    mov     rax, rdx
    ret
