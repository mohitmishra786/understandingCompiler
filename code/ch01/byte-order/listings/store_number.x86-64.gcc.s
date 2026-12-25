# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bytes.c
store_number:
    mov     DWORD PTR [rdi], 305419896
    ret
