# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bytes.c
load_big_loop:
    mov     eax, dword ptr [rdi]
    bswap   eax
    ret
