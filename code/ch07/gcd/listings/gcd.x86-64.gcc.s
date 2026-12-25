# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/gcd.c
gcd:
    mov     eax, edi
    test    esi, esi
    jne     .L2
    jmp     .L10
.L11:
    mov     esi, edx
.L2:
    xor     edx, edx
    div     esi
    mov     eax, esi
    test    edx, edx
    jne     .L11
    mov     eax, esi
    ret
.L10:
    mov     esi, edi
    mov     eax, esi
    ret
