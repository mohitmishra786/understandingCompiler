# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -fno-unroll-loops -S -masm=intel cpp/growth.cc
growth_cpp:
    lea     rax, [rdi+rsi*4]
    movss   xmm0, DWORD PTR .LC0[rip]
    cmp     rax, rdi
    je      .L4
.L3:
    mulss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rax, rdi
    jne     .L3
    ret
.L4:
    ret
.LC0:
    .long   1065353216
