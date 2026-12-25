# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -mpopcnt -S -masm=intel c/popcount.c
ones_neighbors:
    xor     eax, eax
    popcnt  eax, edi
    ret
