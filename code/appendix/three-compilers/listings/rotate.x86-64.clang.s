# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
rotate:
    mov     eax, edi
    rol     eax, 7
    ret
