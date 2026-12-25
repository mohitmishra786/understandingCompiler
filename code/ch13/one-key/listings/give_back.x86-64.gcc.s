# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/lock.c
give_back:
    mov     DWORD PTR [rdi], 0
    ret
