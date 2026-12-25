# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/split.c
mixed:
    mov     r9, rsi
    mov     r8, rcx
    cmp     rcx, 1
    jle     .L7
    lea     rax, [rcx-2]
    cmp     rax, 2
    jbe     .L13
    lea     r10, [rcx-1]
    pcmpeqd xmm1, xmm1
    xor     eax, eax
    mov     rcx, r10
    psrld   xmm1, 29
    shr     rcx, 2
    mov     rsi, rcx
    sal     rsi, 4
.L10:
    movdqu  xmm0, XMMWORD PTR [rdx+4+rax]
    paddd   xmm0, xmm1
    movups  XMMWORD PTR [rdi+4+rax], xmm0
    add     rax, 16
    cmp     rax, rsi
    jne     .L10
    sal     rcx, 2
    lea     rax, [rcx+1]
    cmp     r10, rcx
    je      .L11
.L9:
    mov     esi, DWORD PTR [rdx+rax*4]
    lea     ecx, [rsi+7]
    mov     DWORD PTR [rdi+rax*4], ecx
    lea     rcx, [rax+1]
    cmp     r8, rcx
    jle     .L11
    mov     esi, DWORD PTR [rdx+4+rax*4]
    lea     ecx, [rsi+7]
    mov     DWORD PTR [rdi+4+rax*4], ecx
    lea     rcx, [rax+2]
    cmp     r8, rcx
    jle     .L11
    mov     edx, DWORD PTR [rdx+8+rax*4]
    add     edx, 7
    mov     DWORD PTR [rdi+8+rax*4], edx
.L11:
    mov     edx, DWORD PTR [r9]
    lea     rax, [r9+4]
    lea     rcx, [r9+r8*4]
.L12:
    lea     edx, [rdx+1+rdx*2]
    add     rax, 4
    mov     DWORD PTR [rax-4], edx
    cmp     rax, rcx
    jne     .L12
.L7:
    ret
.L13:
    mov     eax, 1
    jmp     .L9
