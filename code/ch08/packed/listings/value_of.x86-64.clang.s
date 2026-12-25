# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/reading.c
value_of:
    mov     eax, dword ptr [rdi + 1]
    ret
