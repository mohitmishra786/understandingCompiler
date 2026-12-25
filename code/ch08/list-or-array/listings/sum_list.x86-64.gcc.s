# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/sums.c
sum_list:
    xor     eax, eax
    test    rdi, rdi
    je      .L4
.L3:
    add     rax, QWORD PTR [rdi+8]
    mov     rdi, QWORD PTR [rdi]
    test    rdi, rdi
    jne     .L3
    ret
.L4:
    ret
