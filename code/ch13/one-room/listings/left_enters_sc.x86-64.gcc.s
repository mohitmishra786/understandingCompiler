# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/room.c
left_enters_sc:
    mov     eax, 1
    xchg    eax, DWORD PTR [rdi]
    mov     eax, DWORD PTR [rdi+64]
    test    eax, eax
    sete    al
    ret
