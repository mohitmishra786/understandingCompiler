# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/kept.c
used:
    test    edi, edi
    jle     .LBB1_3
    mov     eax, 6
.LBB1_2:
    dec     edi
    jne     .LBB1_2
.LBB1_3:
    ret
