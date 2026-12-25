# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/room.c
left_enters:
    mov     DWORD PTR [rdi], 1
    mov     eax, DWORD PTR [rdi+64]
    test    eax, eax
    sete    al
    ret
