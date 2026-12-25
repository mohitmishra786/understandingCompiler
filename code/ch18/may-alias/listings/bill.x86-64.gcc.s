# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    mov     eax, DWORD PTR [rdi]
    mov     DWORD PTR [rsi], 1
    add     eax, DWORD PTR [rdi]
    ret
