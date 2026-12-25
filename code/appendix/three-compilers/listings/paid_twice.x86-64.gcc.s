# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
paid_twice:
    mov     eax, DWORD PTR [rdi]
    mov     DWORD PTR [rsi], 0x00000000
    add     eax, eax
    ret
