# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/range.c
is_teen:
    sub     edi, 13
    cmp     edi, 6
    setbe   al
    ret
