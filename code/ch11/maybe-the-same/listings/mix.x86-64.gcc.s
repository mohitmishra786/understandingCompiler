# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/mix.c
mix:
    mov     r8, rcx
    test    rcx, rcx
    jle     .L1
    mov     r9, rcx
    lea     rcx, [rcx-1]
    cmp     rcx, 6
    jbe     .L9
    lea     rax, [rdi-1]
    mov     r10, rax
    sub     r10, rsi
    cmp     r10, 14
    jbe     .L9
    sub     rax, rdx
    cmp     rax, 14
    jbe     .L9
    cmp     rcx, 14
    jbe     .L10
    mov     rcx, r8
    xor     eax, eax
    and     rcx, -16
.L5:
    movdqu  xmm0, XMMWORD PTR [rsi+rax]
    movdqu  xmm2, XMMWORD PTR [rdx+rax]
    pavgb   xmm0, xmm2
    movups  XMMWORD PTR [rdi+rax], xmm0
    add     rax, 16
    cmp     rcx, rax
    jne     .L5
    cmp     r8, rcx
    je      .L1
    mov     r9, r8
    mov     rax, rcx
    sub     r9, rcx
    lea     r10, [r9-1]
    cmp     r10, 6
    jbe     .L6
.L4:
    movq    xmm0, QWORD PTR [rsi+rcx]
    movq    xmm1, QWORD PTR [rdx+rcx]
    pavgb   xmm0, xmm1
    movq    QWORD PTR [rdi+rcx], xmm0
    mov     rcx, r9
    and     rcx, -8
    and     r9d, 7
    je      .L1
    add     rax, rcx
.L6:
    movzx   r9d, BYTE PTR [rsi+rax]
    movzx   ecx, BYTE PTR [rdx+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+rax], cl
    lea     rcx, [rax+1]
    cmp     r8, rcx
    jle     .L1
    movzx   r9d, BYTE PTR [rsi+1+rax]
    movzx   ecx, BYTE PTR [rdx+1+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+1+rax], cl
    lea     rcx, [rax+2]
    cmp     r8, rcx
    jle     .L1
    movzx   r9d, BYTE PTR [rdx+2+rax]
    movzx   ecx, BYTE PTR [rsi+2+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+2+rax], cl
    lea     rcx, [rax+3]
    cmp     r8, rcx
    jle     .L1
    movzx   r9d, BYTE PTR [rsi+3+rax]
    movzx   ecx, BYTE PTR [rdx+3+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+3+rax], cl
    lea     rcx, [rax+4]
    cmp     r8, rcx
    jle     .L1
    movzx   r9d, BYTE PTR [rsi+4+rax]
    movzx   ecx, BYTE PTR [rdx+4+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+4+rax], cl
    lea     rcx, [rax+5]
    cmp     r8, rcx
    jle     .L1
    movzx   r9d, BYTE PTR [rsi+5+rax]
    movzx   ecx, BYTE PTR [rdx+5+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+5+rax], cl
    lea     rcx, [rax+6]
    cmp     r8, rcx
    jle     .L1
    movzx   ecx, BYTE PTR [rsi+6+rax]
    movzx   edx, BYTE PTR [rdx+6+rax]
    lea     edx, [rcx+1+rdx]
    sar     edx
    mov     BYTE PTR [rdi+6+rax], dl
    ret
.L9:
    xor     eax, eax
.L7:
    movzx   r9d, BYTE PTR [rsi+rax]
    movzx   ecx, BYTE PTR [rdx+rax]
    lea     ecx, [r9+1+rcx]
    sar     ecx
    mov     BYTE PTR [rdi+rax], cl
    add     rax, 1
    cmp     r8, rax
    jne     .L7
.L1:
    ret
.L10:
    xor     ecx, ecx
    xor     eax, eax
    jmp     .L4
