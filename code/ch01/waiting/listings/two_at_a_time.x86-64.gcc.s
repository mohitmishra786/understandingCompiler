# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/waiting.c
two_at_a_time:
    imul    edi, esi
    imul    edx, ecx
    mov     eax, edi
    imul    eax, edx
    ret
