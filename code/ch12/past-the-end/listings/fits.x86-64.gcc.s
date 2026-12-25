# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fits.c
fits:
    sub     rdx, rdi
    cmp     rdx, rsi
    setnb   al
    ret
