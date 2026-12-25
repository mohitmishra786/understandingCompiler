# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/order.c
add_next:
    cmp     rsi, 2
    jl      .LBB1_9
    mov     ecx, dword ptr [rdi]
    cmp     rsi, 5
    jae     .LBB1_3
    xor     eax, eax
    jmp     .LBB1_7
.LBB1_3:
    lea     rdx, [rsi - 1]
    mov     rax, rdx
    and     rax, -4
    movd    xmm0, ecx
    pshufd  xmm0, xmm0, 0
    xor     ecx, ecx
.LBB1_4:
    movdqa  xmm1, xmm0
    movups  xmm0, xmmword ptr [rdi + 4*rcx + 4]
    shufps  xmm1, xmm0, 3
    shufps  xmm1, xmm0, 152
    paddd   xmm1, xmm0
    movdqu  xmmword ptr [rdi + 4*rcx], xmm1
    add     rcx, 4
    cmp     rax, rcx
    jne     .LBB1_4
    cmp     rdx, rax
    je      .LBB1_9
    pshufd  xmm0, xmm0, 255
    movd    ecx, xmm0
.LBB1_7:
    inc     rax
.LBB1_8:
    mov     edx, dword ptr [rdi + 4*rax]
    add     ecx, edx
    mov     dword ptr [rdi + 4*rax - 4], ecx
    inc     rax
    mov     ecx, edx
    cmp     rsi, rax
    jne     .LBB1_8
.LBB1_9:
    ret
