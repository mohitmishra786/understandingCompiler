# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/grid.c
cell:
    lea     rax, [rsi + 4*rsi]
    lea     rax, [rdi + 8*rax]
    mov     eax, dword ptr [rax + 4*rdx]
    ret
