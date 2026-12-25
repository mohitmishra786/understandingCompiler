# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
gcd:
    mov     eax, edi
    test    esi, esi
    jne     .L26
    jmp     .L29
.L28:
    mov     esi, edx
.L26:
    cdq
    idiv    esi
    mov     eax, esi
    test    edx, edx
    jne     .L28
    mov     eax, esi
    ret
.L29:
    mov     esi, edi
    mov     eax, esi
    ret
