# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
clear:
    test    esi, esi
    jle     .L22
    mov     esi, esi
    lea     rdx, [0+rsi*4]
    xor     esi, esi
    jmp     memset
.L22:
    ret
