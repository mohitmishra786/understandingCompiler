# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lock.c
take_key:
.L2:
    mov     eax, 1
    xchg    eax, DWORD PTR [rdi]
    test    eax, eax
    je      .L7
.L3:
    mov     eax, DWORD PTR [rdi]
    test    eax, eax
    jne     .L3
    jmp     .L2
.L7:
    ret
