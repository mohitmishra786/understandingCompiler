# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/order.c
order_total:
    imul    edi, esi
    lea     eax, [rdi+rdx]
    ret
