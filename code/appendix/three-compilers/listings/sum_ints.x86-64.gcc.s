# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
sum_ints:
    test    esi, esi
    jle     .L9
    mov     esi, esi
    xor     eax, eax
    lea     rdx, [rdi+rsi*4]
.L8:
    add     eax, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rdi, rdx
    jne     .L8
    ret
.L9:
    xor     eax, eax
    ret
