# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/parking.c
minutes_per_week:
    push    rbp
    mov     rbp, rsp
    mov     DWORD PTR [rbp-4], 24
    mov     eax, DWORD PTR [rbp-4]
    imul    eax, eax, 60
    mov     DWORD PTR [rbp-8], eax
    mov     edx, DWORD PTR [rbp-8]
    mov     eax, edx
    sal     eax, 3
    sub     eax, edx
    mov     DWORD PTR [rbp-12], eax
    cmp     DWORD PTR [rbp-12], 10000
    jle     .L4
    mov     eax, DWORD PTR [rbp-12]
    jmp     .L5
.L4:
    mov     eax, 0
.L5:
    pop     rbp
    ret
