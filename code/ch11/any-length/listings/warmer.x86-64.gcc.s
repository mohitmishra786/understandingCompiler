# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/warmer.c
warmer:
    mov     r8d, edx
    test    rsi, rsi
    jle     .L1
    lea     rax, [rsi-1]
    cmp     rax, 2
    jbe     .L5
    mov     rcx, rsi
    movd    xmm2, edx
    mov     rax, rdi
    shr     rcx, 2
    pshufd  xmm1, xmm2, 0
    mov     rdx, rcx
    sal     rdx, 4
    add     rdx, rdi
.L4:
    movdqu  xmm0, XMMWORD PTR [rax]
    add     rax, 16
    paddd   xmm0, xmm1
    movups  XMMWORD PTR [rax-16], xmm0
    cmp     rax, rdx
    jne     .L4
    lea     rax, [0+rcx*4]
    cmp     rsi, rax
    je      .L1
.L3:
    lea     rdx, [rax+1]
    add     DWORD PTR [rdi+rax*4], r8d
    cmp     rsi, rdx
    jle     .L1
    lea     rdx, [rax+2]
    add     DWORD PTR [rdi+4+rax*4], r8d
    cmp     rsi, rdx
    jle     .L1
    add     DWORD PTR [rdi+8+rax*4], r8d
.L1:
    ret
.L5:
    xor     eax, eax
    jmp     .L3
