# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/store.c
store_seq_cst:
    xchg    dword ptr [rdi], esi
    ret
