# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/scale.c
scale:
    test    rsi, rsi
    jle     .L1
    lea     rcx, [rdi+rsi*4]
.L3:
    mov     eax, DWORD PTR [rdi]
    imul    eax, DWORD PTR [rdx]
    add     rdi, 4
    mov     DWORD PTR [rdi-4], eax
    cmp     rdi, rcx
    jne     .L3
.L1:
    ret
