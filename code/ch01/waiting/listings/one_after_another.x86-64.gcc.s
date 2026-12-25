# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/waiting.c
one_after_another:
    imul    edi, esi
    imul    edi, edx
    mov     eax, edi
    imul    eax, ecx
    ret
