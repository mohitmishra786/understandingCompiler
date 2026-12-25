# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/mail.c
look:
    mov     eax, dword ptr [rdi + 64]
    test    eax, eax
    je      .LBB1_1
    mov     eax, dword ptr [rdi]
    ret
.LBB1_1:
    mov     eax, -1
    ret
