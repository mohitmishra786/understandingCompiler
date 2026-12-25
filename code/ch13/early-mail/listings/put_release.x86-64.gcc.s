# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/mail.c
put_release:
    mov     DWORD PTR [rdi], esi
    mov     DWORD PTR [rdi+64], 1
    ret
