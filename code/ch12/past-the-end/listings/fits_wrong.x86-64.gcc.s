# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel wrong/fits.c
fits:
    xor     eax, eax
    test    rsi, rsi
    js      .L1
    add     rdi, rsi
    cmp     rdx, rdi
    setnb   al
.L1:
    ret
