# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ticket.c
price_of:
    lea     rax, [rsi+rsi*2]
    movsd   xmm0, QWORD PTR [rdi+8+rax*8]
    ret
