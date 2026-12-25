# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pixel.c
with_green:
    and     edi, 63519
    and     esi, 63
    shl     esi, 5
    lea     eax, [rsi + rdi]
    ret
