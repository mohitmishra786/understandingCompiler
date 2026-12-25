# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/order.c
add_eighth:
    cmp     rsi, 8
    jle     .L14
    lea     rax, [rsi-9]
    cmp     rax, 2
    jbe     .L19
    mov     rdx, rsi
    movdqu  xmm2, XMMWORD PTR [rdi+16]
    movdqu  xmm1, XMMWORD PTR [rdi]
    lea     r8, [rsi-8]
    shr     rdx, 2
    mov     rax, rdi
    sub     rdx, 2
    mov     rcx, rdx
    sal     rcx, 4
    add     rcx, rdi
    jmp     .L17
.L20:
    movdqa  xmm2, xmm0
.L17:
    movdqu  xmm0, XMMWORD PTR [rax+32]
    add     rax, 16
    paddd   xmm0, xmm1
    movdqa  xmm1, xmm2
    movups  XMMWORD PTR [rax+16], xmm0
    cmp     rcx, rax
    jne     .L20
    sal     rdx, 2
    lea     rax, [rdx+8]
    cmp     r8, rdx
    je      .L14
.L18:
    mov     edx, DWORD PTR [rdi-32+rax*4]
    add     DWORD PTR [rdi+rax*4], edx
    add     rax, 1
    cmp     rsi, rax
    jg      .L18
.L14:
    ret
.L19:
    mov     eax, 8
    jmp     .L18
