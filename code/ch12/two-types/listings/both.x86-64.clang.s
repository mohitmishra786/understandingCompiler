# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel wrong/two.c
both:
    mov     qword ptr [rdi], 1
    mov     qword ptr [rsi], 2
    mov     eax, 1
    ret
