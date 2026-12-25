# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/distance.c
seventh:
    add     rsi, rdx
    add     rdi, QWORD PTR [rsp+8]
    add     rsi, rcx
    mov     rax, rdi
    add     rsi, r8
    add     rsi, r9
    sub     rax, rsi
    ret
