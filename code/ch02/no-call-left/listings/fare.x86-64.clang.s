# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fare.c
fare:
    lea     edi, [rdi + 4*rdi]
    shl     edi, 4
    add     edi, 120
    mov     eax, edi
    sar     eax, 3
    sub     edi, eax
    jmp     log_fare@PLT
