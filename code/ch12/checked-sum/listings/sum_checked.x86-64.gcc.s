# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/sum.c
sum_checked:
    mov     rcx, rdx
    test    rsi, rsi
    jle     .L13
    xor     edx, edx
    xor     eax, eax
.L12:
    add     eax, DWORD PTR [rdi+rdx*4]
    jo      .L17
    add     rdx, 1
    cmp     rsi, rdx
    jne     .L12
.L8:
    mov     DWORD PTR [rcx], eax
    mov     eax, 1
    ret
.L17:
    xor     eax, eax
    ret
.L13:
    xor     eax, eax
    jmp     .L8
