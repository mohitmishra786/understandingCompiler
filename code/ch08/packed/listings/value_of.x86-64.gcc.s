# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/reading.c
value_of:
    mov     eax, DWORD PTR [rdi+1]
    ret
