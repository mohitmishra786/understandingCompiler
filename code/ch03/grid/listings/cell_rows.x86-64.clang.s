# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/grid.c
cell_rows:
    mov     rax, qword ptr [rdi + 8*rsi]
    mov     eax, dword ptr [rax + 4*rdx]
    ret
