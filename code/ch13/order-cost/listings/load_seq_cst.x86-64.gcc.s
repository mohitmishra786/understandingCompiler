# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/store.c
load_seq_cst:
    mov     eax, DWORD PTR [rdi]
    ret
