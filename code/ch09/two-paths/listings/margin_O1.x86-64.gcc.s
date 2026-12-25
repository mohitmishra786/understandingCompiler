# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/pages.c
margin:
    test    edi, edi
    je      .L6
    mov     edx, 6
    mov     eax, 14
.L5:
    add     eax, edx
    ret
.L6:
    mov     edx, 10
    mov     eax, 10
    jmp     .L5
