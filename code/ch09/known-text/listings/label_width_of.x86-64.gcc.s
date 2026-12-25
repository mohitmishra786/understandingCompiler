# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/text.c
label_width_of:
    test    esi, esi
    jle     .L6
    push    rbx
    mov     ebx, esi
    call    strlen
    imul    eax, ebx
    pop     rbx
    ret
.L6:
    xor     eax, eax
    ret
