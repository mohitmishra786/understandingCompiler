# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sum.c
sum:
    test    rsi, rsi
    jle     .L4
    lea     rcx, [rdi+rsi*4]
    xor     edx, edx
.L3:
    mov     eax, edx
    add     rdi, 4
    shr     eax, 3
    xor     eax, DWORD PTR [rdi-4]
    add     edx, eax
    cmp     rdi, rcx
    jne     .L3
    mov     eax, edx
    ret
.L4:
    xor     edx, edx
    mov     eax, edx
    ret
