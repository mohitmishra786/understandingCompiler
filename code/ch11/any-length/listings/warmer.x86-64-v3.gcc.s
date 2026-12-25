# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/warmer.c
warmer:
    vmovd   xmm2, edx
    mov     r8d, edx
    vpbroadcastd ymm2, xmm2
    test    rsi, rsi
    jle     .L8
    lea     rax, [rsi-1]
    cmp     rax, 6
    jbe     .L6
    mov     rcx, rsi
    vmovdqa ymm1, ymm2
    mov     rax, rdi
    shr     rcx, 3
    mov     rdx, rcx
    sal     rdx, 5
    add     rdx, rdi
.L4:
    vpaddd  ymm0, ymm1, YMMWORD PTR [rax]
    add     rax, 32
    vmovdqu YMMWORD PTR [rax-32], ymm0
    cmp     rdx, rax
    jne     .L4
    lea     rax, [0+rcx*8]
    cmp     rsi, rax
    je      .L8
    mov     rdx, rax
.L3:
    mov     rcx, rsi
    sub     rcx, rax
    lea     r9, [rcx-1]
    cmp     r9, 2
    jbe     .L5
    vpaddd  xmm2, xmm2, XMMWORD PTR [rdi+rax*4]
    vmovdqu XMMWORD PTR [rdi+rax*4], xmm2
    mov     rax, rcx
    and     rax, -4
    and     ecx, 3
    je      .L8
    add     rdx, rax
.L5:
    lea     rax, [rdx+1]
    add     DWORD PTR [rdi+rdx*4], r8d
    cmp     rsi, rax
    jle     .L8
    lea     rax, [rdx+2]
    add     DWORD PTR [rdi+4+rdx*4], r8d
    cmp     rsi, rax
    jle     .L8
    add     DWORD PTR [rdi+8+rdx*4], r8d
.L8:
    vzeroupper
    ret
.L6:
    xor     eax, eax
    xor     edx, edx
    jmp     .L3
