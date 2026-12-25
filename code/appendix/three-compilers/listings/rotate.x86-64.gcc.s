# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
rotate:
    mov     eax, edi
    rol     eax, 7
    ret
