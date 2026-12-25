# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/grid.c
cell_rows:
    mov     rax, QWORD PTR [rdi+rsi*8]
    mov     eax, DWORD PTR [rax+rdx*4]
    ret
