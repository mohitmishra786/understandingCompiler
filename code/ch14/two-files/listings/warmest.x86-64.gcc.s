# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/station.c
warmest:
    sub     rsp, 24
    mov     QWORD PTR [rsp+8], rbp
    test    esi, esi
    jle     .L4
    mov     esi, esi
    mov     QWORD PTR [rsp], rbx
    mov     ebp, -64
    mov     rbx, rdi
    mov     QWORD PTR [rsp+16], r12
    lea     r12, [rdi+rsi*4]
.L3:
    mov     edi, DWORD PTR [rbx]
    call    celsius
    cmp     ebp, eax
    cmovl   ebp, eax
    add     rbx, 4
    cmp     rbx, r12
    jne     .L3
    mov     eax, ebp
    mov     rbx, QWORD PTR [rsp]
    mov     r12, QWORD PTR [rsp+16]
    mov     rbp, QWORD PTR [rsp+8]
    add     rsp, 24
    ret
.L4:
    mov     ebp, -64
    mov     eax, ebp
    mov     rbp, QWORD PTR [rsp+8]
    add     rsp, 24
    ret
