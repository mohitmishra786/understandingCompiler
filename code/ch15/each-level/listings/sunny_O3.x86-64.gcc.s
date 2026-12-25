# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/sunny.c
sunny:
    test    esi, esi
    jle     .L9
    lea     eax, [rsi-1]
    cmp     eax, 2
    jbe     .L10
    mov     ecx, esi
    mov     r10d, 60
    pxor    xmm2, xmm2
    mov     rax, rdi
    shr     ecx, 2
    movd    xmm3, r10d
    mov     edx, ecx
    pshufd  xmm3, xmm3, 0
    sal     rdx, 4
    add     rdx, rdi
.L4:
    movdqu  xmm1, XMMWORD PTR [rax]
    add     rax, 16
    movdqa  xmm0, xmm1
    pcmpgtd xmm0, xmm3
    pand    xmm0, xmm1
    paddd   xmm2, xmm0
    cmp     rax, rdx
    jne     .L4
    movdqa  xmm0, xmm2
    lea     edx, [0+rcx*4]
    psrldq  xmm0, 8
    paddd   xmm2, xmm0
    movdqa  xmm0, xmm2
    psrldq  xmm0, 4
    paddd   xmm2, xmm0
    movd    eax, xmm2
    cmp     esi, edx
    je      .L1
.L3:
    mov     r9d, edx
    xor     r8d, r8d
    mov     ecx, DWORD PTR [rdi+r9*4]
    cmp     ecx, 61
    cmovl   ecx, r8d
    add     eax, ecx
    lea     ecx, [rdx+1]
    cmp     esi, ecx
    jle     .L1
    mov     ecx, DWORD PTR [rdi+4+r9*4]
    cmp     ecx, 61
    cmovl   ecx, r8d
    add     edx, 2
    add     eax, ecx
    cmp     esi, edx
    jle     .L1
    mov     edx, DWORD PTR [rdi+8+r9*4]
    cmp     edx, 61
    cmovl   edx, r8d
    add     eax, edx
    ret
.L9:
    xor     eax, eax
.L1:
    ret
.L10:
    xor     edx, edx
    xor     eax, eax
    jmp     .L3
