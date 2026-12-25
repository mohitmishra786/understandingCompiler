# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/distance.c
value_of:
    mov     rax, QWORD PTR [rsp+24]
    ret
