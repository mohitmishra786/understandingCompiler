# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/step.c
largest_step:
    mov     r8, rdi
    mov     rdi, rsi
    cmp     rsi, 1
    jle     .L6
    lea     rax, [rsi-2]
    cmp     rax, 2
    jbe     .L7
    lea     rsi, [rsi-1]
    mov     rax, r8
    pxor    xmm2, xmm2
    mov     rdx, rsi
    shr     rdx, 2
    mov     rcx, rdx
    sal     rcx, 4
    add     rcx, r8
.L4:
    movdqu  xmm0, XMMWORD PTR [rax+4]
    movdqu  xmm3, XMMWORD PTR [rax]
    add     rax, 16
    psubd   xmm0, xmm3
    movdqa  xmm1, xmm0
    pcmpgtd xmm1, xmm2
    pand    xmm0, xmm1
    pandn   xmm1, xmm2
    movdqa  xmm2, xmm1
    por     xmm2, xmm0
    cmp     rcx, rax
    jne     .L4
    movdqa  xmm0, xmm2
    sal     rdx, 2
    psrldq  xmm0, 8
    lea     rax, [rdx+1]
    movdqa  xmm1, xmm0
    pcmpgtd xmm1, xmm2
    pand    xmm0, xmm1
    pandn   xmm1, xmm2
    por     xmm1, xmm0
    movdqa  xmm2, xmm1
    psrldq  xmm2, 4
    movdqa  xmm0, xmm2
    pcmpgtd xmm0, xmm1
    pand    xmm2, xmm0
    pandn   xmm0, xmm1
    por     xmm0, xmm2
    movd    ecx, xmm0
    cmp     rsi, rdx
    je      .L1
.L3:
    mov     edx, DWORD PTR [r8-4+rax*4]
.L5:
    mov     r9d, edx
    mov     edx, DWORD PTR [r8+rax*4]
    mov     esi, edx
    sub     esi, r9d
    cmp     ecx, esi
    cmovl   ecx, esi
    add     rax, 1
    cmp     rdi, rax
    jg      .L5
.L1:
    mov     eax, ecx
    ret
.L6:
    xor     ecx, ecx
    mov     eax, ecx
    ret
.L7:
    mov     eax, 1
    xor     ecx, ecx
    jmp     .L3
