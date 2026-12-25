# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/fade.c
fade:
    mov     eax, edx
    test    rsi, rsi
    jle     .L1
    lea     edx, [rdx+2]
    lea     rcx, [rdi+rsi*4]
    imul    edx, eax
    add     edx, 1
.L3:
    mov     eax, DWORD PTR [rdi]
    add     rdi, 4
    imul    eax, edx
    mov     DWORD PTR [rdi-4], eax
    cmp     rdi, rcx
    jne     .L3
.L1:
    ret
