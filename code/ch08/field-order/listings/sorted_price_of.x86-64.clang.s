# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ticket.c
sorted_price_of:
    shl     rsi, 4
    movsd   xmm0, qword ptr [rdi + rsi]
    ret
