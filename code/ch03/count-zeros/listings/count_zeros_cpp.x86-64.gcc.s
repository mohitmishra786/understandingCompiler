# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -fno-tree-vectorize -S -masm=intel cpp/zeros.cc
count_zeros_cpp:
    lea     rdx, [rdi+rsi*4]
    xor     eax, eax
    cmp     rdi, rdx
    je      .L5
.L4:
    cmp     DWORD PTR [rdi], 1
    adc     rax, 0
    add     rdi, 4
    cmp     rdi, rdx
    jne     .L4
    ret
.L5:
    ret
