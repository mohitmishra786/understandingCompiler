# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/order.c
add_next:
    cmp     rsi, 1
    jle     .L6
    lea     rax, [rsi-2]
    cmp     rax, 2
    jbe     .L11
    sub     rsi, 1
    mov     rax, rdi
    mov     rdx, rsi
    shr     rdx, 2
    mov     rcx, rdx
    sal     rcx, 4
    add     rcx, rdi
.L9:
    movdqu  xmm0, XMMWORD PTR [rax]
    movdqu  xmm1, XMMWORD PTR [rax+4]
    add     rax, 16
    paddd   xmm0, xmm1
    movups  XMMWORD PTR [rax-16], xmm0
    cmp     rax, rcx
    jne     .L9
    lea     rax, [0+rdx*4]
    cmp     rsi, rax
    je      .L6
.L8:
    mov     ecx, DWORD PTR [rdi+rax*4]
.L10:
    mov     edx, ecx
    mov     ecx, DWORD PTR [rdi+4+rax*4]
    add     edx, ecx
    mov     DWORD PTR [rdi+rax*4], edx
    add     rax, 1
    cmp     rsi, rax
    jg      .L10
.L6:
    ret
.L11:
    xor     eax, eax
    sub     rsi, 1
    jmp     .L8
