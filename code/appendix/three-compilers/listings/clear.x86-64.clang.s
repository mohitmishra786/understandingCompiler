# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
clear:
    test    esi, esi
    jle     .LBB6_1
    mov     edx, esi
    shl     rdx, 2
    xor     esi, esi
    jmp     memset@PLT
.LBB6_1:
    ret
