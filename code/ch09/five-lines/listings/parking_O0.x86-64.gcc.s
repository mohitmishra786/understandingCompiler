# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/parking.c
parking:
    push    rbp
    mov     rbp, rsp
    mov     DWORD PTR [rbp-20], edi
    mov     DWORD PTR [rbp-4], 15
    mov     DWORD PTR [rbp-8], 240
    mov     eax, DWORD PTR [rbp-8]
    movsxd  rdx, eax
    imul    rdx, rdx, -2004318071
    shr     rdx, 32
    add     edx, eax
    mov     ecx, edx
    sar     ecx, 5
    cdq
    mov     eax, ecx
    sub     eax, edx
    mov     DWORD PTR [rbp-12], eax
    mov     eax, DWORD PTR [rbp-20]
    sub     eax, DWORD PTR [rbp-4]
    mov     DWORD PTR [rbp-16], eax
    mov     eax, DWORD PTR [rbp-16]
    imul    eax, DWORD PTR [rbp-12]
    pop     rbp
    ret
