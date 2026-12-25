# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/five.c
fits_five_by_hand:
    imul    eax, edi, -858993459
    cmp     eax, 858993460
    setb    al
    ret
