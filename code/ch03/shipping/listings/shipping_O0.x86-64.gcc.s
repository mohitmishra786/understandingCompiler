# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/shipping.c
shipping:
    push    rbp
    mov     rbp, rsp
    mov     DWORD PTR [rbp-20], edi
    mov     DWORD PTR [rbp-24], esi
    mov     edx, DWORD PTR [rbp-20]
    mov     eax, edx
    add     eax, eax
    add     eax, edx
    mov     DWORD PTR [rbp-4], eax
    cmp     DWORD PTR [rbp-24], 0
    je      .L2
    add     DWORD PTR [rbp-4], 15
    jmp     .L3
.L2:
    cmp     DWORD PTR [rbp-4], 9
    jg      .L3
    mov     DWORD PTR [rbp-4], 10
.L3:
    mov     eax, DWORD PTR [rbp-4]
    pop     rbp
    ret
