# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/vowel.c
is_vowel_by_hand:
    movzx   edi, dil
    mov     eax, 1065233
    sub     edi, 97
    bt      eax, edi
    setc    al
    xor     edx, edx
    cmp     edi, 32
    cmovnb  eax, edx
    ret
