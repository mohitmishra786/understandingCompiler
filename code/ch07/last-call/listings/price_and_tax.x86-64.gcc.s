# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/last.c
price_and_tax:
    sub     rsp, 8
    call    price
    add     rsp, 8
    add     eax, 5
    ret
