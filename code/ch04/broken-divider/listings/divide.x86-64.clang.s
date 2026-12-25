# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/divider.c
divide:
    mov     eax, esi
    mov     rcx, rsi
    shr     rcx, 32
    mov     edx, edi
    imul    rax, rdx
    shr     rax, 32
    shr     eax, cl
    ret
