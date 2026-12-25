# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/mail.c
look_acquire:
    mov     eax, DWORD PTR [rdi+64]
    test    eax, eax
    je      .L9
    mov     eax, DWORD PTR [rdi]
    ret
.L9:
    mov     eax, -1
    ret
