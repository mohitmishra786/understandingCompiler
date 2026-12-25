# GCC 16.2.0, x86-64-v4
# gcc -std=c17 -O2 -march=x86-64-v4 -S -masm=intel c/order.c
add_eighth:
    cmp     rsi, 8
    jle     .L26
    lea     rax, [rsi-9]
    cmp     rax, 6
    jbe     .L22
    mov     rax, rsi
    vmovdqu ymm0, YMMWORD PTR [rdi]
    lea     r8, [rsi-8]
    mov     rdx, rdi
    shr     rax, 3
    sub     rax, 1
    mov     rcx, rax
    sal     rcx, 5
    add     rcx, rdi
.L20:
    vpaddd  ymm0, ymm0, YMMWORD PTR [rdx+32]
    add     rdx, 32
    vmovdqu YMMWORD PTR [rdx], ymm0
    cmp     rcx, rdx
    jne     .L20
    sal     rax, 3
    cmp     r8, rax
    je      .L25
    add     rax, 8
    vzeroupper
.L21:
    mov     edx, DWORD PTR [rdi-32+rax*4]
    add     DWORD PTR [rdi+rax*4], edx
    add     rax, 1
    cmp     rsi, rax
    jg      .L21
    ret
.L25:
    vzeroupper
.L26:
    ret
.L22:
    mov     eax, 8
    jmp     .L21
