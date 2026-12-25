# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/popcount.c
ones_loop:
    xor     edx, edx
    test    edi, edi
    je      .L4
.L6:
    lea     eax, [rdi-1]
    add     edx, 1
    and     edi, eax
    jne     .L6
.L4:
    mov     eax, edx
    ret
