# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/mix.c
mix_apart:
    mov     r8, rdx
    mov     r9, rcx
    test    rcx, rcx
    jle     .L6
    lea     rax, [rcx-1]
    cmp     rax, 14
    jbe     .L11
    mov     rdx, rcx
    xor     eax, eax
    and     rdx, -16
.L9:
    movdqu  xmm0, XMMWORD PTR [rsi+rax]
    movdqu  xmm1, XMMWORD PTR [r8+rax]
    pavgb   xmm0, xmm1
    movups  XMMWORD PTR [rdi+rax], xmm0
    add     rax, 16
    cmp     rax, rdx
    jne     .L9
    cmp     rax, r9
    je      .L6
.L10:
    movzx   ecx, BYTE PTR [rsi+rax]
    movzx   edx, BYTE PTR [r8+rax]
    lea     edx, [rcx+1+rdx]
    sar     edx
    mov     BYTE PTR [rdi+rax], dl
    add     rax, 1
    cmp     r9, rax
    jg      .L10
.L6:
    ret
.L11:
    xor     eax, eax
    jmp     .L10
