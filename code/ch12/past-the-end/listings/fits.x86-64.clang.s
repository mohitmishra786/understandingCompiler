# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fits.c
fits:
    sub     rdx, rdi
    cmp     rsi, rdx
    setbe   al
    ret
