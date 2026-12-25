# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill_shop:
    mov     eax, DWORD PTR [rdi]
    mov     DWORD PTR [rdi+4], 1
    add     eax, eax
    ret
