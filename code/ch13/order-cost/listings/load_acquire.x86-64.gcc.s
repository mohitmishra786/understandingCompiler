# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/store.c
load_acquire:
    mov     eax, DWORD PTR [rdi]
    ret
