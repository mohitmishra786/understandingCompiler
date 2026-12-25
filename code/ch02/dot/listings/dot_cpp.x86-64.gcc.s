# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/dot.cc
dot_cpp:
    lea     r8, [rdi+rdx*4]
    mov     rcx, rdi
    cmp     r8, rdi
    je      .L6
    mov     rax, r8
    sub     rax, rdi
    sub     rax, 4
    cmp     rax, 8
    jbe     .L7
    shr     rax, 2
    pxor    xmm0, xmm0
    lea     rdi, [rax+1]
    xor     eax, eax
    mov     r9, rdi
    shr     r9, 2
    mov     rdx, r9
    sal     rdx, 4
.L4:
    movups  xmm1, XMMWORD PTR [rcx+rax]
    movups  xmm3, XMMWORD PTR [rsi+rax]
    add     rax, 16
    mulps   xmm1, xmm3
    addss   xmm0, xmm1
    movaps  xmm2, xmm1
    shufps  xmm2, xmm1, 85
    addss   xmm0, xmm2
    movaps  xmm2, xmm1
    unpckhps xmm2, xmm1
    shufps  xmm1, xmm1, 255
    addss   xmm0, xmm2
    addss   xmm0, xmm1
    cmp     rax, rdx
    jne     .L4
    sal     r9, 2
    cmp     rdi, r9
    je      .L1
    add     rcx, rax
    add     rsi, rax
.L3:
    sub     r8, rcx
    xor     eax, eax
.L5:
    movss   xmm1, DWORD PTR [rcx+rax]
    mulss   xmm1, DWORD PTR [rsi+rax]
    add     rax, 4
    addss   xmm0, xmm1
    cmp     r8, rax
    jne     .L5
    ret
.L6:
    pxor    xmm0, xmm0
.L1:
    ret
.L7:
    pxor    xmm0, xmm0
    jmp     .L3
