# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/until_one.c
until_one:
    jmp     .L11
.L4:
    test    dil, 1
    lea     eax, [rdi+1+rdi*2]
    cmovne  edi, eax
    shr     edi
.L11:
    cmp     edi, 1
    jne     .L4
    mov     eax, 1
    ret
