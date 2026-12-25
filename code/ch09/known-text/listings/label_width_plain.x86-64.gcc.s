# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-builtin -S -masm=intel c/text.c
label_width:
    push    rbx
    mov     ebx, edi
    mov     edi, OFFSET FLAT:.LC0
    call    strlen
    imul    eax, ebx
    pop     rbx
    ret
