# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/scale.c
scale_promise:
    test    rsi, rsi
    jle     .L6
    mov     ecx, DWORD PTR [rdx]
    lea     rdx, [rdi+rsi*4]
.L8:
    mov     eax, DWORD PTR [rdi]
    add     rdi, 4
    imul    eax, ecx
    mov     DWORD PTR [rdi-4], eax
    cmp     rdi, rdx
    jne     .L8
.L6:
    ret
