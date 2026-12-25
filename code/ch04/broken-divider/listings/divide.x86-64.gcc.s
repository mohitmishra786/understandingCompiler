# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/divider.c
divide:
    mov     eax, esi
    mov     edi, edi
    mov     rcx, rsi
    imul    rax, rdi
    sar     rcx, 32
    shr     rax, 32
    shr     eax, cl
    ret
