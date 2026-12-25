# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ticket.c
price_of:
    lea     rax, [rsi + 2*rsi]
    movsd   xmm0, qword ptr [rdi + 8*rax + 8]
    ret
