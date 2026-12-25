# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/last.c
next_price:
    add     edi, 1
    jmp     price
