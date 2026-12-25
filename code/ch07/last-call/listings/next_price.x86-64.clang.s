# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/last.c
next_price:
    inc     edi
    jmp     price@PLT
