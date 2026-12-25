# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/scratch.c
distinct_stack:
    sub     rsp, 144
    pxor    xmm0, xmm0
    movaps  XMMWORD PTR [rsp-120], xmm0
    movaps  XMMWORD PTR [rsp-104], xmm0
    movaps  XMMWORD PTR [rsp-88], xmm0
    movaps  XMMWORD PTR [rsp-72], xmm0
    movaps  XMMWORD PTR [rsp-56], xmm0
    movaps  XMMWORD PTR [rsp-40], xmm0
    movaps  XMMWORD PTR [rsp-24], xmm0
    movaps  XMMWORD PTR [rsp-8], xmm0
    movaps  XMMWORD PTR [rsp+8], xmm0
    movaps  XMMWORD PTR [rsp+24], xmm0
    movaps  XMMWORD PTR [rsp+40], xmm0
    movaps  XMMWORD PTR [rsp+56], xmm0
    movaps  XMMWORD PTR [rsp+72], xmm0
    movaps  XMMWORD PTR [rsp+88], xmm0
    movaps  XMMWORD PTR [rsp+104], xmm0
    movaps  XMMWORD PTR [rsp+120], xmm0
    test    rsi, rsi
    jle     .L17
    lea     rdx, [rdi+rsi]
.L14:
    movzx   eax, BYTE PTR [rdi]
    add     rdi, 1
    mov     BYTE PTR [rsp-120+rax], 1
    cmp     rdi, rdx
    jne     .L14
    movsx   eax, BYTE PTR [rsp-120]
.L13:
    lea     rdx, [rsp-119]
    xor     ecx, ecx
    jmp     .L16
.L20:
    movsx   eax, BYTE PTR [rdx]
    add     rdx, 1
.L16:
    add     ecx, eax
    lea     rax, [rsp+136]
    cmp     rdx, rax
    jne     .L20
    mov     eax, ecx
    add     rsp, 144
    ret
.L17:
    xor     eax, eax
    jmp     .L13
