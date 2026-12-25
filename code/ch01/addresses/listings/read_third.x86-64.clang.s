# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/addresses.c
read_third:
    mov     eax, dword ptr [rdi + 8]
    ret
