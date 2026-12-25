# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/widths.c
from_signed_byte:
    movsx   eax, dil
    ret
