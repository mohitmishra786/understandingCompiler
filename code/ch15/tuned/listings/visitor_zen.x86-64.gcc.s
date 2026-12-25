# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -mtune=znver5 -S -masm=intel c/tuned.c
visitor:
    mov     eax, DWORD PTR [rdi]
    inc     eax
    mov     DWORD PTR [rdi], eax
    ret
