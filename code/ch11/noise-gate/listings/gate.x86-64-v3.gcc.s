# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/gate.c
gate:
    vmovd   xmm5, edx
    mov     r8d, edx
    vpbroadcastd ymm5, xmm5
    test    rsi, rsi
    jle     .L12
    lea     rax, [rsi-1]
    vpcmpeqd ymm6, ymm6, ymm6
    cmp     rax, 6
    jbe     .L10
    mov     rcx, rsi
    vmovdqa ymm4, ymm5
    mov     rax, rdi
    xor     edx, edx
    shr     rcx, 3
    vpsrld  ymm3, ymm6, 30
.L5:
    vmovdqu ymm2, YMMWORD PTR [rax]
    vpcmpgtd ymm1, ymm4, ymm2
    vptest  ymm1, ymm1
    je      .L4
    vpsrad  ymm0, ymm2, 31
    vpand   ymm0, ymm0, ymm3
    vpaddd  ymm0, ymm0, ymm2
    vpsrad  ymm0, ymm0, 2
    vpmaskmovd YMMWORD PTR [rax], ymm1, ymm0
.L4:
    add     rdx, 1
    add     rax, 32
    cmp     rcx, rdx
    jne     .L5
    sal     rcx, 3
    cmp     rsi, rcx
    je      .L12
    mov     rax, rcx
.L3:
    mov     r9, rsi
    sub     r9, rcx
    lea     rdx, [r9-1]
    cmp     rdx, 2
    jbe     .L6
    lea     rcx, [rdi+rcx*4]
    mov     rdx, r9
    vmovdqu xmm2, XMMWORD PTR [rcx]
    shr     rdx, 2
    vpcmpgtd xmm0, xmm5, xmm2
    vptest  xmm0, xmm0
    je      .L7
    vpsrad  xmm1, xmm2, 31
    vpsrld  xmm6, xmm6, 30
    vpand   xmm1, xmm1, xmm6
    vpaddd  xmm1, xmm1, xmm2
    vpsrad  xmm1, xmm1, 2
    vpmaskmovd XMMWORD PTR [rcx], xmm0, xmm1
.L7:
    sal     rdx, 2
    cmp     r9, rdx
    je      .L12
    add     rax, rdx
.L6:
    lea     rcx, [0+rax*4]
    mov     edx, DWORD PTR [rdi+rcx]
    cmp     r8d, edx
    jle     .L8
    test    edx, edx
    lea     r9d, [rdx+3]
    cmovs   edx, r9d
    sar     edx, 2
    mov     DWORD PTR [rdi+rcx], edx
.L8:
    lea     rdx, [rax+1]
    cmp     rsi, rdx
    jle     .L12
    mov     edx, DWORD PTR [rdi+4+rcx]
    cmp     r8d, edx
    jle     .L9
    test    edx, edx
    lea     r9d, [rdx+3]
    cmovs   edx, r9d
    sar     edx, 2
    mov     DWORD PTR [rdi+4+rcx], edx
.L9:
    add     rax, 2
    cmp     rsi, rax
    jle     .L12
    mov     eax, DWORD PTR [rdi+8+rcx]
    cmp     r8d, eax
    jle     .L12
    test    eax, eax
    lea     edx, [rax+3]
    cmovs   eax, edx
    sar     eax, 2
    mov     DWORD PTR [rdi+8+rcx], eax
.L12:
    vzeroupper
    ret
.L10:
    xor     ecx, ecx
    xor     eax, eax
    jmp     .L3
