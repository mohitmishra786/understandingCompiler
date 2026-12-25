# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lowest.c
is_power_of_two:
    xor     eax, eax
    test    edi, edi
    je      .L4
    lea     eax, [rdi-1]
    test    eax, edi
    sete    al
    movzx   eax, al
.L4:
    ret
