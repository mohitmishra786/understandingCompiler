# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/gcd.c
gcd:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 16
    mov     DWORD PTR [rbp-4], edi
    mov     DWORD PTR [rbp-8], esi
    cmp     DWORD PTR [rbp-8], 0
    jne     .L2
    mov     eax, DWORD PTR [rbp-4]
    jmp     .L3
.L2:
    mov     eax, DWORD PTR [rbp-4]
    mov     edx, 0
    div     DWORD PTR [rbp-8]
    mov     eax, DWORD PTR [rbp-8]
    mov     esi, edx
    mov     edi, eax
    call    gcd
.L3:
    leave
    ret
