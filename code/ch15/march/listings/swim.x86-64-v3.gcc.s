# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -ffinite-math-only -fno-signed-zeros \
#   -march=x86-64-v3 -S -masm=intel c/swim.c
swim:
    mov     r8d, edx
    test    edx, edx
    jle     .L6
    vbroadcastss ymm2, DWORD PTR .LC2[rip]
    lea     eax, [rdx-1]
    vpxor   xmm1, xmm1, xmm1
    cmp     eax, 6
    jbe     .L7
    mov     ecx, edx
    xor     eax, eax
    vmovaps ymm3, ymm2
    shr     ecx, 3
    mov     edx, ecx
    sal     rdx, 5
.L4:
    vmulps  ymm0, ymm3, YMMWORD PTR [rdi+rax]
    vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax]
    add     rax, 32
    vmaxps  ymm1, ymm1, ymm0
    cmp     rdx, rax
    jne     .L4
    vextractf128 xmm4, ymm1, 0x1
    lea     eax, [0+rcx*8]
    vmaxps  xmm0, xmm4, xmm1
    vmovhlps xmm3, xmm0, xmm0
    vmaxps  xmm3, xmm3, xmm0
    vshufps xmm0, xmm3, xmm3, 85
    vmaxps  xmm0, xmm0, xmm3
    cmp     r8d, eax
    je      .L12
    vmaxps  xmm1, xmm1, xmm4
    mov     edx, eax
.L3:
    mov     ecx, r8d
    sub     ecx, eax
    lea     r9d, [rcx-1]
    cmp     r9d, 2
    jbe     .L5
    vmulps  xmm0, xmm2, XMMWORD PTR [rdi+rax*4]
    vaddps  xmm0, xmm0, XMMWORD PTR [rsi+rax*4]
    mov     eax, ecx
    and     eax, -4
    and     ecx, 3
    vmaxps  xmm0, xmm0, xmm1
    vmovhlps xmm1, xmm0, xmm0
    vmaxps  xmm1, xmm1, xmm0
    vshufps xmm0, xmm1, xmm1, 85
    vmaxps  xmm0, xmm0, xmm1
    je      .L12
    add     edx, eax
.L5:
    mov     eax, edx
    vmovss  xmm1, DWORD PTR .LC2[rip]
    lea     ecx, [rdx+1]
    vmulss  xmm2, xmm1, DWORD PTR [rdi+rax*4]
    vaddss  xmm2, xmm2, DWORD PTR [rsi+rax*4]
    vmaxss  xmm0, xmm0, xmm2
    cmp     r8d, ecx
    jle     .L12
    vmulss  xmm2, xmm1, DWORD PTR [rdi+4+rax*4]
    add     edx, 2
    vaddss  xmm2, xmm2, DWORD PTR [rsi+4+rax*4]
    vmaxss  xmm0, xmm0, xmm2
    cmp     r8d, edx
    jle     .L12
    vmulss  xmm1, xmm1, DWORD PTR [rdi+8+rax*4]
    vaddss  xmm1, xmm1, DWORD PTR [rsi+8+rax*4]
    vmaxss  xmm0, xmm0, xmm1
    vzeroupper
    ret
.L12:
    vzeroupper
    ret
.L6:
    vxorps  xmm0, xmm0, xmm0
    ret
.L7:
    xor     eax, eax
    xor     edx, edx
    vxorps  xmm0, xmm0, xmm0
    jmp     .L3
.LC2:
    .long   1112014848
