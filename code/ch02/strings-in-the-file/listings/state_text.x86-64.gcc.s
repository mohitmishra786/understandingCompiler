# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/state.c
state_text:
    test    edi, edi
    mov     edx, OFFSET FLAT:.LC1
    mov     eax, OFFSET FLAT:.LC0
    cmovne  rax, rdx
    ret
