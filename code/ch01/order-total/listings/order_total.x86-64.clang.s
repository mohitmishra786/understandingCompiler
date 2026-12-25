# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/order.c
order_total:
    imul    edi, esi
    lea     eax, [rdi + rdx]
    ret
