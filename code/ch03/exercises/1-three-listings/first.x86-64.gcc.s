# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel three.c
first:
    mov     eax, DWORD PTR [rdi+4+rsi*4]
    add     eax, DWORD PTR [rdi+rsi*4]
    cdqe
    ret
