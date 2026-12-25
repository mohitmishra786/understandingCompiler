# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ticket.c
sorted_price_of:
    sal     rsi, 4
    movsd   xmm0, QWORD PTR [rdi+rsi]
    ret
