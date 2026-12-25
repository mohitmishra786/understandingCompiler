# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/list.c
list_length:
    xor     eax, eax
    test    rdi, rdi
    je      .L4
.L3:
    mov     rdi, QWORD PTR [rdi+8]
    add     rax, 1
    test    rdi, rdi
    jne     .L3
    ret
.L4:
    ret
