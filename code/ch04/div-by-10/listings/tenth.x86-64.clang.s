# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/tenth.c
tenth:
    mov     ecx, edi
    mov     eax, 3435973837
    imul    rax, rcx
    shr     rax, 35
    ret
