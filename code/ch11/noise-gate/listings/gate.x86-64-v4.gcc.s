# GCC 16.2.0, x86-64-v4
# gcc -std=c17 -O3 -march=x86-64-v4 -S -masm=intel c/gate.c
gate:
    mov     r8d, edx
    vpbroadcastd zmm5, edx
    test    rsi, rsi
    jle     .L22
    vpxor   xmm6, xmm6, xmm6
    lea     rax, [rsi-1]
    vpxor   xmm7, xmm7, xmm7
    vpternlogd zmm6, zmm6, zmm6, 0xFF
    cmp     rax, 14
    jbe     .L14
    mov     rcx, rsi
    vmovdqa32 zmm2, zmm5
    mov     rax, rdi
    xor     edx, edx
    shr     rcx, 4
    vmovdqa32 zmm4, zmm7
    vmovdqa32 zmm3, zmm6
.L5:
    vmovdqu32 zmm1, ZMMWORD PTR [rax]
    vpcmpd  k1, zmm1, zmm2, 1
    kortestw k1, k1
    je      .L4
    vpcmpd  k2, zmm1, zmm4, 1
    vpsrld  zmm0{k2}{z}, zmm3, 30
    vpaddd  zmm0, zmm0, zmm1
    vpsrad  zmm0, zmm0, 2
    vmovdqu32 ZMMWORD PTR [rax]{k1}, zmm0
.L4:
    add     rdx, 1
    add     rax, 64
    cmp     rcx, rdx
    jne     .L5
    sal     rcx, 4
    cmp     rsi, rcx
    je      .L22
    mov     rax, rcx
.L3:
    mov     r9, rsi
    sub     r9, rcx
    lea     rdx, [r9-1]
    cmp     rdx, 6
    jbe     .L6
    lea     rcx, [rdi+rcx*4]
    mov     rdx, r9
    vmovdqu ymm1, YMMWORD PTR [rcx]
    shr     rdx, 3
    vpcmpd  k1, ymm1, ymm5, 1
    kortestb k1, k1
    je      .L7
    vpcmpd  k2, ymm1, ymm7, 1
    vpsrld  ymm0{k2}{z}, ymm6, 30
    vpaddd  ymm0, ymm0, ymm1
    vpsrad  ymm0, ymm0, 2
    vmovdqu32 YMMWORD PTR [rcx]{k1}, ymm0
.L7:
    sal     rdx, 3
    cmp     r9, rdx
    je      .L22
    add     rax, rdx
.L6:
    lea     rdx, [0+rax*4]
    mov     ecx, DWORD PTR [rdi+rdx]
    cmp     r8d, ecx
    jg      .L24
.L8:
    lea     rcx, [rax+1]
    cmp     rsi, rcx
    jle     .L22
    mov     ecx, DWORD PTR [rdi+4+rdx]
    cmp     r8d, ecx
    jg      .L25
.L9:
    lea     rcx, [rax+2]
    cmp     rsi, rcx
    jle     .L22
    mov     ecx, DWORD PTR [rdi+8+rdx]
    cmp     ecx, r8d
    jge     .L10
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+8+rdx], ecx
.L10:
    lea     rcx, [rax+3]
    cmp     rsi, rcx
    jle     .L22
    mov     ecx, DWORD PTR [rdi+12+rdx]
    cmp     ecx, r8d
    jge     .L11
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+12+rdx], ecx
.L11:
    lea     rcx, [rax+4]
    cmp     rsi, rcx
    jle     .L22
    mov     ecx, DWORD PTR [rdi+16+rdx]
    cmp     r8d, ecx
    jle     .L12
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+16+rdx], ecx
.L12:
    lea     rcx, [rax+5]
    cmp     rsi, rcx
    jle     .L22
    mov     ecx, DWORD PTR [rdi+20+rdx]
    cmp     r8d, ecx
    jg      .L26
.L13:
    add     rax, 6
    cmp     rsi, rax
    jle     .L22
    lea     rcx, [rdi+24+rdx]
    mov     eax, DWORD PTR [rcx]
    cmp     r8d, eax
    jle     .L22
    test    eax, eax
    lea     edx, [rax+3]
    cmovs   eax, edx
    sar     eax, 2
    mov     DWORD PTR [rcx], eax
.L22:
    vzeroupper
    ret
.L24:
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+rdx], ecx
    jmp     .L8
.L25:
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+4+rdx], ecx
    jmp     .L9
.L26:
    test    ecx, ecx
    lea     r9d, [rcx+3]
    cmovs   ecx, r9d
    sar     ecx, 2
    mov     DWORD PTR [rdi+20+rdx], ecx
    jmp     .L13
.L14:
    xor     ecx, ecx
    xor     eax, eax
    jmp     .L3
