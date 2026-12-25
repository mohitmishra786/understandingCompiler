# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
load_big:
    mov     eax, dword ptr [rdi]
    bswap   eax
    ret
