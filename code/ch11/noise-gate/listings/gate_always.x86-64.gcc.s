# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/gate.c
gate_always:
    movd    xmm6, edx
    mov     r8, rsi
    mov     ecx, edx
    pshufd  xmm5, xmm6, 0
    test    rsi, rsi
    jle     .L7
    lea     rax, [rsi-1]
    cmp     rax, 2
    jbe     .L14
    shr     rsi, 2
    pcmpeqd xmm3, xmm3
    movdqa  xmm4, xmm5
    mov     rax, rdi
    mov     rdx, rsi
    psrld   xmm3, 30
    sal     rdx, 4
    add     rdx, rdi
.L10:
    movdqu  xmm2, XMMWORD PTR [rax]
    movdqa  xmm1, xmm4
    add     rax, 16
    movdqa  xmm0, xmm2
    pcmpgtd xmm1, xmm2
    psrad   xmm0, 31
    pand    xmm0, xmm3
    paddd   xmm0, xmm2
    psrad   xmm0, 2
    pand    xmm0, xmm1
    pandn   xmm1, xmm2
    por     xmm1, xmm0
    movups  XMMWORD PTR [rax-16], xmm1
    cmp     rdx, rax
    jne     .L10
    lea     rax, [0+rsi*4]
    mov     rdx, rax
    cmp     r8, rax
    je      .L7
.L9:
    sub     r8, rax
    cmp     r8, 1
    je      .L11
    movq    xmm2, QWORD PTR .LC1[rip]
    movq    xmm1, QWORD PTR [rdi+rax*4]
    movdqa  xmm0, xmm1
    pcmpgtd xmm5, xmm1
    psrad   xmm0, 31
    pand    xmm0, xmm2
    paddd   xmm0, xmm1
    psrad   xmm0, 2
    pand    xmm0, xmm5
    pandn   xmm5, xmm1
    por     xmm5, xmm0
    movq    QWORD PTR [rdi+rax*4], xmm5
    mov     rax, r8
    and     rax, -2
    and     r8d, 1
    je      .L7
    add     rdx, rax
.L11:
    lea     rdx, [rdi+rdx*4]
    mov     eax, DWORD PTR [rdx]
    cmp     ecx, eax
    jle     .L13
    test    eax, eax
    lea     ecx, [rax+3]
    cmovs   eax, ecx
    sar     eax, 2
.L13:
    mov     DWORD PTR [rdx], eax
    ret
.L7:
    ret
.L14:
    xor     eax, eax
    xor     edx, edx
    jmp     .L9
.LC1:
    .long   3
    .long   3
