# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/grid.c
cell_flat:
    imul    rsi, rdx
    lea     rax, [rdi + 4*rsi]
    mov     eax, dword ptr [rax + 4*rcx]
    ret
