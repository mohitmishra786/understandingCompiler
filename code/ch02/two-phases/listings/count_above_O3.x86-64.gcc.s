# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/phases.c
count_above:
    mov     r8d, edx
    test    rsi, rsi
    jle     .L10
    lea     rax, [rsi-1]
    cmp     rax, 3
    jbe     .L11
    mov     rcx, rsi
    movd    xmm6, edx
    pxor    xmm2, xmm2
    mov     rax, rdi
    shr     rcx, 2
    pcmpeqd xmm4, xmm4
    movdqa  xmm1, xmm2
    pshufd  xmm5, xmm6, 0
    mov     rdx, rcx
    psrld   xmm4, 31
    sal     rdx, 4
    add     rdx, rdi
.L9:
    movdqu  xmm0, XMMWORD PTR [rax]
    add     rax, 16
    pcmpgtd xmm0, xmm5
    pand    xmm0, xmm4
    movdqa  xmm3, xmm0
    punpckhdq xmm0, xmm2
    punpckldq xmm3, xmm2
    paddq   xmm1, xmm3
    paddq   xmm1, xmm0
    cmp     rdx, rax
    jne     .L9
    movdqa  xmm0, xmm1
    lea     rdx, [0+rcx*4]
    psrldq  xmm0, 8
    paddq   xmm1, xmm0
    movq    rax, xmm1
    cmp     rsi, rdx
    je      .L6
.L8:
    xor     ecx, ecx
    cmp     DWORD PTR [rdi+rdx*4], r8d
    setg    cl
    add     rax, rcx
    lea     rcx, [rdx+1]
    cmp     rsi, rcx
    jle     .L6
    xor     ecx, ecx
    cmp     r8d, DWORD PTR [rdi+4+rdx*4]
    setl    cl
    add     rax, rcx
    lea     rcx, [rdx+2]
    cmp     rsi, rcx
    jle     .L6
    xor     ecx, ecx
    cmp     r8d, DWORD PTR [rdi+8+rdx*4]
    setl    cl
    add     rax, rcx
    lea     rcx, [rdx+3]
    cmp     rsi, rcx
    jle     .L6
    cmp     r8d, DWORD PTR [rdi+12+rdx*4]
    setl    dl
    movzx   edx, dl
    add     rax, rdx
    ret
.L10:
    xor     eax, eax
.L6:
    ret
.L11:
    xor     edx, edx
    xor     eax, eax
    jmp     .L8
