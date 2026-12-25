# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/invert.cc
invert:
    mov     rdx, QWORD PTR [rdi]
    cmp     QWORD PTR [rdi+8], rdx
    je      .L1
    xor     eax, eax
.L3:
    not     BYTE PTR [rdx+rax]
    mov     rdx, QWORD PTR [rdi]
    add     rax, 1
    mov     rcx, QWORD PTR [rdi+8]
    sub     rcx, rdx
    cmp     rax, rcx
    jb      .L3
.L1:
    ret
