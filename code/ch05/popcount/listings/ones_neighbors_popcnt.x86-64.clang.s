# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -mpopcnt -S -masm=intel c/popcount.c
ones_neighbors:
    popcnt  eax, edi
    ret
