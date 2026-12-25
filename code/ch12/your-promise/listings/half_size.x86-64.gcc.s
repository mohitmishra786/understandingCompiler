# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/half.c
half_size:
    mov     eax, edi
    sar     eax
    ret
