# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -fno-tree-vectorize -fno-unroll-loops -S \
#   -masm=intel cpp/largest.cc
_Z7largestIiET_PKS0_l:
    mov     edx, DWORD PTR [rdi]
    cmp     rsi, 1
    jle     .L1
    lea     rax, [rdi+4]
    lea     rsi, [rdi+rsi*4]
.L3:
    mov     ecx, DWORD PTR [rax]
    cmp     edx, ecx
    cmovl   edx, ecx
    add     rax, 4
    cmp     rax, rsi
    jne     .L3
.L1:
    mov     eax, edx
    ret
