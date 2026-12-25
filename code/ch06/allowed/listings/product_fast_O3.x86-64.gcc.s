# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -ffast-math -S -masm=intel c/allowed.c
product:
    test    rsi, rsi
    jle     .L5
    lea     rax, [rsi-1]
    cmp     rax, 3
    jbe     .L6
    mov     rcx, rsi
    movss   xmm0, DWORD PTR .LC1[rip]
    mov     rax, rdi
    shr     rcx, 2
    mov     rdx, rcx
    shufps  xmm0, xmm0, 0
    sal     rdx, 4
    add     rdx, rdi
.L4:
    movups  xmm2, XMMWORD PTR [rax]
    add     rax, 16
    mulps   xmm0, xmm2
    cmp     rdx, rax
    jne     .L4
    movdqa  xmm1, xmm0
    lea     rax, [0+rcx*4]
    psrldq  xmm1, 8
    mulps   xmm0, xmm1
    movdqa  xmm1, xmm0
    psrldq  xmm1, 4
    mulps   xmm0, xmm1
    cmp     rsi, rax
    je      .L1
.L3:
    lea     rdx, [rax+1]
    mulss   xmm0, DWORD PTR [rdi+rax*4]
    cmp     rsi, rdx
    jle     .L1
    lea     rdx, [rax+2]
    mulss   xmm0, DWORD PTR [rdi+4+rax*4]
    cmp     rsi, rdx
    jle     .L1
    lea     rdx, [rax+3]
    mulss   xmm0, DWORD PTR [rdi+8+rax*4]
    cmp     rsi, rdx
    jle     .L1
    mulss   xmm0, DWORD PTR [rdi+12+rax*4]
    ret
.L5:
    movss   xmm0, DWORD PTR .LC1[rip]
.L1:
    ret
.L6:
    movss   xmm0, DWORD PTR .LC1[rip]
    xor     eax, eax
    jmp     .L3
.LC1:
    .long   1065353216
