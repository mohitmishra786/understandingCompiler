# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/shipping.c
shipping:
    lea     eax, [rdi+rdi*2]
    mov     edx, 10
    cmp     eax, edx
    lea     ecx, [rax+15]
    cmovl   eax, edx
    test    esi, esi
    cmovne  eax, ecx
    ret
