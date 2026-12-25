# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/keys.c
mix:
    test    rsi, rsi
    jle     .L4
    lea     rcx, [rdi+rsi*4]
    mov     edx, 1
.L3:
    mov     eax, DWORD PTR [rdi]
    add     rdi, 4
    or      eax, 1
    imul    edx, eax
    cmp     rdi, rcx
    jne     .L3
    mov     eax, edx
    ret
.L4:
    mov     edx, 1
    mov     eax, edx
    ret
