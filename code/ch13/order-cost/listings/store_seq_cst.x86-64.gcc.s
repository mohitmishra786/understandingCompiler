# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/store.c
store_seq_cst:
    xchg    esi, DWORD PTR [rdi]
    ret
