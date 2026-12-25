# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/dot.cc
dot_cpp:
    push    rbp
    pxor    xmm0, xmm0
    mov     rbp, rsp
    and     rsp, -32
    cmp     rdx, 7
    jle     .L4
    sub     rdx, 8
    mov     r8, rsi
    movaps  XMMWORD PTR [rsp-32], xmm0
    and     rdx, -8
    movaps  XMMWORD PTR [rsp-16], xmm0
    lea     rsi, [rdx+8]
    xor     edx, edx
.L3:
    lea     rax, [0+rdx*4]
    add     rdx, 8
    lea     rcx, [rdi+rax]
    add     rax, r8
    movups  xmm0, XMMWORD PTR [rax]
    movups  xmm2, XMMWORD PTR [rcx]
    mulps   xmm0, xmm2
    addps   xmm0, XMMWORD PTR [rsp-32]
    movaps  XMMWORD PTR [rsp-64], xmm0
    movups  xmm1, XMMWORD PTR [rax+16]
    movups  xmm0, XMMWORD PTR [rcx+16]
    mulps   xmm0, xmm1
    movdqa  xmm1, XMMWORD PTR [rsp-64]
    addps   xmm0, XMMWORD PTR [rsp-16]
    movaps  XMMWORD PTR [rsp-32], xmm1
    movaps  XMMWORD PTR [rsp-48], xmm0
    movaps  XMMWORD PTR [rsp-16], xmm0
    cmp     rdx, rsi
    jne     .L3
.L2:
    pxor    xmm0, xmm0
    addss   xmm0, DWORD PTR [rsp-32]
    addss   xmm0, DWORD PTR [rsp-28]
    addss   xmm0, DWORD PTR [rsp-24]
    addss   xmm0, DWORD PTR [rsp-20]
    addss   xmm0, DWORD PTR [rsp-16]
    addss   xmm0, DWORD PTR [rsp-12]
    addss   xmm0, DWORD PTR [rsp-8]
    addss   xmm0, DWORD PTR [rsp-4]
    leave
    ret
.L4:
    movaps  XMMWORD PTR [rsp-32], xmm0
    movaps  XMMWORD PTR [rsp-16], xmm0
    jmp     .L2
