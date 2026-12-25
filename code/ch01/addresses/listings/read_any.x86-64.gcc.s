# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/addresses.c
read_any:
    mov     eax, DWORD PTR [rdi+rsi*4]
    ret
