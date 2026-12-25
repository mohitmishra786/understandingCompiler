# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/rotate.c
rotate:
    mov     eax, edi
    mov     ecx, esi
    rol     eax, cl
    ret
