# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tuned.c
visitor:
    mov     eax, DWORD PTR [rdi]
    add     eax, 1
    mov     DWORD PTR [rdi], eax
    ret
