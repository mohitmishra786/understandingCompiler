# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -fno-tree-vectorize -fno-unroll-loops -S \
#   -masm=intel cpp/largest.cc
_Z7largestIdET_PKS0_l:
    movsd   xmm0, QWORD PTR [rdi]
    cmp     rsi, 1
    jle     .L7
    lea     rax, [rdi+8]
    lea     rdx, [rdi+rsi*8]
.L9:
    movsd   xmm1, QWORD PTR [rax]
    add     rax, 8
    maxsd   xmm1, xmm0
    movapd  xmm0, xmm1
    cmp     rax, rdx
    jne     .L9
.L7:
    ret
