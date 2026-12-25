# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/addresses.c
read_first:
    mov     eax, DWORD PTR [rdi]
    ret
