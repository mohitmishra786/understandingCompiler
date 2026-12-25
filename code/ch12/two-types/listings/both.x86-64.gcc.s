# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel wrong/two.c
both:
    mov     QWORD PTR [rdi], 1
    mov     eax, 1
    mov     QWORD PTR [rsi], 2
    ret
