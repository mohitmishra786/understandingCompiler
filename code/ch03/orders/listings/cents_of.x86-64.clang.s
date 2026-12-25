# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/orders.c
cents_of:
    shl     rsi, 4
    mov     eax, dword ptr [rdi + rsi + 8]
    ret
