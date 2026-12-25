# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel wrong/fits.c
fits:
    add     rdi, rsi
    cmp     rdi, rdx
    setbe   al
    ret
