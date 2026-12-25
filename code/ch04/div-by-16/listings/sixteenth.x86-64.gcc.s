# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pages.c
sixteenth:
    test    edi, edi
    lea     eax, [rdi+15]
    cmovns  eax, edi
    sar     eax, 4
    ret
