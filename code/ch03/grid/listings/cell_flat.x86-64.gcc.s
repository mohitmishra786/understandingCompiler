# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/grid.c
cell_flat:
    imul    rdx, rsi
    add     rdx, rcx
    mov     eax, DWORD PTR [rdi+rdx*4]
    ret
