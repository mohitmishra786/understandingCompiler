# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/step.c
largest_step:
    cmp     rsi, 1
    jle     .L4
    lea     rcx, [rdi-4+rsi*4]
    xor     edx, edx
.L3:
    mov     eax, DWORD PTR [rdi+4]
    sub     eax, DWORD PTR [rdi]
    cmp     edx, eax
    cmovl   edx, eax
    add     rdi, 4
    cmp     rcx, rdi
    jne     .L3
    mov     eax, edx
    ret
.L4:
    xor     edx, edx
    mov     eax, edx
    ret
