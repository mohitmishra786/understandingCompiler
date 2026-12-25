# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/waiting.c
one_after_another:
    mov     eax, edx
    imul    edi, esi
    imul    eax, ecx
    imul    eax, edi
    ret
