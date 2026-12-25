# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -fno-unroll-loops -fassociative-math \
#   -fno-signed-zeros -fno-trapping-math -S -masm=intel c/loops.c
total:
    test    esi, esi
    jle     .L5
    lea     eax, [rsi-1]
    cmp     eax, 2
    jbe     .L6
    mov     ecx, esi
    mov     rax, rdi
    pxor    xmm0, xmm0
    shr     ecx, 2
    mov     edx, ecx
    sal     rdx, 4
    add     rdx, rdi
.L4:
    movups  xmm2, XMMWORD PTR [rax]
    add     rax, 16
    addps   xmm0, xmm2
    cmp     rax, rdx
    jne     .L4
    movaps  xmm1, xmm0
    lea     eax, [0+rcx*4]
    movhlps xmm1, xmm0
    addps   xmm1, xmm0
    movaps  xmm0, xmm1
    shufps  xmm0, xmm1, 85
    addps   xmm0, xmm1
    cmp     esi, eax
    je      .L1
.L3:
    mov     edx, eax
    lea     ecx, [rax+1]
    addss   xmm0, DWORD PTR [rdi+rdx*4]
    cmp     esi, ecx
    jle     .L1
    add     eax, 2
    addss   xmm0, DWORD PTR [rdi+4+rdx*4]
    cmp     esi, eax
    jle     .L1
    addss   xmm0, DWORD PTR [rdi+8+rdx*4]
    ret
.L5:
    pxor    xmm0, xmm0
.L1:
    ret
.L6:
    xor     eax, eax
    pxor    xmm0, xmm0
    jmp     .L3
