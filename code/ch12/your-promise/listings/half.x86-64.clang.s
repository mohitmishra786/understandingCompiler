# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/half.c
half:
    mov     eax, edi
    shr     eax, 31
    add     eax, edi
    sar     eax
    ret
