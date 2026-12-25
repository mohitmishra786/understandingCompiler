# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -mavxvnni -fno-unroll-loops -S -masm=intel c/dot.c
dot_bytes:
    mov     r8, rsi
    mov     r9, rdx
    test    rdx, rdx
    jle     .L9
    lea     rax, [rdx-1]
    vpxor   xmm0, xmm0, xmm0
    cmp     rax, 126
    jbe     .L10
    mov     r10, r9
    mov     rax, rdi
    vmovdqa ymm3, ymm0
    mov     rdx, rsi
    and     r10, -128
    vmovdqa ymm1, ymm0
    vmovdqa ymm2, ymm0
    lea     rcx, [rdi+r10]
.L4:
    vmovdqu ymm4, YMMWORD PTR [rax]
    sub     rax, -128
    sub     rdx, -128
    {vex}   vpdpbusd ymm0, ymm4, YMMWORD PTR [rdx-128]
    vmovdqu ymm4, YMMWORD PTR [rax-96]
    {vex}   vpdpbusd ymm2, ymm4, YMMWORD PTR [rdx-96]
    vmovdqu ymm4, YMMWORD PTR [rax-64]
    {vex}   vpdpbusd ymm1, ymm4, YMMWORD PTR [rdx-64]
    vmovdqu ymm4, YMMWORD PTR [rax-32]
    {vex}   vpdpbusd ymm3, ymm4, YMMWORD PTR [rdx-32]
    cmp     rcx, rax
    jne     .L4
    vpaddd  ymm0, ymm0, ymm2
    vpaddd  ymm1, ymm1, ymm3
    vpaddd  ymm1, ymm1, ymm0
    vextracti128 xmm0, ymm1, 0x1
    vpaddd  xmm0, xmm0, xmm1
    vpsrldq xmm1, xmm0, 8
    vpaddd  xmm1, xmm0, xmm1
    vpsrldq xmm2, xmm1, 4
    vpaddd  xmm1, xmm1, xmm2
    vmovd   eax, xmm1
    cmp     r9, r10
    je      .L30
    mov     rsi, r10
    vzeroupper
.L3:
    mov     rcx, r9
    sub     rcx, r10
    lea     rdx, [rcx-1]
    cmp     rdx, 14
    jbe     .L32
    lea     r11, [rdi+r10]
    mov     rdx, rcx
    lea     rax, [r8+r10]
    vmovdqu xmm1, XMMWORD PTR [r11]
    shr     rdx, 4
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax]
    cmp     rdx, 1
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+16]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+16]
    cmp     rdx, 2
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+32]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+32]
    cmp     rdx, 3
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+48]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+48]
    cmp     rdx, 4
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+64]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+64]
    cmp     rdx, 5
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+80]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+80]
    cmp     rdx, 6
    je      .L7
    vmovdqu xmm1, XMMWORD PTR [r11+96]
    {vex}   vpdpbusd xmm0, xmm1, XMMWORD PTR [rax+96]
.L7:
    vpsrldq xmm1, xmm0, 8
    sal     rdx, 4
    vpaddd  xmm1, xmm0, xmm1
    vpsrldq xmm2, xmm1, 4
    vpaddd  xmm1, xmm1, xmm2
    vmovd   eax, xmm1
    cmp     rcx, rdx
    je      .L1
    vmovdqa xmm1, xmm0
    vpsrldq xmm0, xmm0, 8
    add     rsi, rdx
    vpaddd  xmm0, xmm1, xmm0
.L6:
    sub     rcx, rdx
    lea     r11, [rcx-1]
    cmp     r11, 6
    jbe     .L8
    lea     rax, [r10+rdx]
    mov     rdx, rcx
    vmovq   xmm1, QWORD PTR [rdi+rax]
    vmovq   xmm2, QWORD PTR [r8+rax]
    and     rdx, -8
    and     ecx, 7
    {vex}   vpdpbusd xmm0, xmm1, xmm2
    vpsrlq  xmm1, xmm0, 32
    vpaddd  xmm0, xmm1, xmm0
    vmovd   eax, xmm0
    je      .L1
    add     rsi, rdx
.L8:
    movzx   edx, BYTE PTR [rdi+rsi]
    movsx   ecx, BYTE PTR [r8+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+1]
    cmp     r9, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+1+rsi]
    movsx   ecx, BYTE PTR [r8+1+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+2]
    cmp     r9, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+2+rsi]
    movsx   ecx, BYTE PTR [r8+2+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+3]
    cmp     r9, rdx
    jle     .L1
    movsx   edx, BYTE PTR [r8+3+rsi]
    movzx   ecx, BYTE PTR [rdi+3+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+4]
    cmp     r9, rdx
    jle     .L1
    movsx   edx, BYTE PTR [r8+4+rsi]
    movzx   ecx, BYTE PTR [rdi+4+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+5]
    cmp     r9, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+5+rsi]
    movsx   ecx, BYTE PTR [r8+5+rsi]
    imul    edx, ecx
    add     eax, edx
    lea     rdx, [rsi+6]
    cmp     r9, rdx
    jle     .L1
    movzx   edx, BYTE PTR [rdi+6+rsi]
    movsx   ecx, BYTE PTR [r8+6+rsi]
    imul    edx, ecx
    add     eax, edx
    ret
.L30:
    vzeroupper
.L1:
    ret
.L9:
    xor     eax, eax
    ret
.L10:
    xor     r10d, r10d
    xor     esi, esi
    xor     eax, eax
    jmp     .L3
.L32:
    vmovd   xmm0, eax
    xor     edx, edx
    jmp     .L6
