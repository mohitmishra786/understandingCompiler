# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/share.c
count_up:
    lea     rdx, [rsi+1]
    mov     QWORD PTR [rdi], rsi
    add     rsi, 2
    mov     rax, rdi
    mov     QWORD PTR [rdi+8], rdx
    mov     QWORD PTR [rdi+16], rsi
    ret
