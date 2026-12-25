# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/half.c
half_size:
    mov     eax, edi
    shr     eax
    ret
