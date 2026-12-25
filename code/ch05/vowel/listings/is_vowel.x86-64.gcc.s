# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/vowel.c
is_vowel:
    sub     edi, 97
    mov     eax, 1065233
    bt      rax, rdi
    setc    al
    xor     edx, edx
    cmp     dil, 21
    cmovnb  eax, edx
    ret
