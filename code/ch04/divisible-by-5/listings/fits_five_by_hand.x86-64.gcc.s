# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/five.c
fits_five_by_hand:
    imul    edi, edi, -858993459
    cmp     edi, 858993459
    setbe   al
    ret
