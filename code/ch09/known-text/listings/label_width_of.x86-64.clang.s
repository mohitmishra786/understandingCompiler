# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/text.c
label_width_of:
    push    rbx
    test    esi, esi
    jle     .LBB2_1
    mov     ebx, esi
    call    strlen@PLT
    imul    ebx, eax
    jmp     .LBB2_3
.LBB2_1:
    xor     ebx, ebx
.LBB2_3:
    mov     eax, ebx
    pop     rbx
    ret
