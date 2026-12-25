# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/orders.c
cents_of:
    sal     rsi, 4
    mov     eax, DWORD PTR [rdi+8+rsi]
    ret
