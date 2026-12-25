# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parity.c
parity_by_table:
    mov     eax, edi
    shr     eax, 16
    xor     eax, edi
    movzx   eax, ax
    movzx   eax, BYTE PTR parity_table[rax]
    ret
