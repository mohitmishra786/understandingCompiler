# Go 1.26.12, x86-64
# go build go/tariff.go
total:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L4
    push    rbp
    mov     rbp, rsp
    sub     rsp, 32
    mov     QWORD PTR [rsp+64], rcx
    mov     QWORD PTR [rsp+56], rbx
    mov     QWORD PTR [rsp+48], rax
    mov     QWORD PTR [rsp+72], rdi
    xor     edx, edx
    xor     esi, esi
    jmp     .L3
.L2:
    mov     QWORD PTR [rsp+24], rdx
    mov     DWORD PTR [rsp+20], esi
    mov     ecx, DWORD PTR [rcx+rdx*4]
    mov     rdx, QWORD PTR [rax+24]
    mov     rax, rbx
    mov     ebx, ecx
    call    rdx
    mov     ecx, DWORD PTR [rsp+20]
    lea     esi, [rcx+rax]
    mov     rdx, QWORD PTR [rsp+24]
    inc     rdx
    mov     rax, QWORD PTR [rsp+48]
    mov     rcx, QWORD PTR [rsp+64]
    mov     rbx, QWORD PTR [rsp+56]
    mov     rdi, QWORD PTR [rsp+72]
.L3:
    cmp     rdi, rdx
    jg      .L2
    mov     eax, esi
    add     rsp, 32
    pop     rbp
    ret
.L4:
    mov     QWORD PTR [rsp+8], rax
    mov     QWORD PTR [rsp+16], rbx
    mov     QWORD PTR [rsp+24], rcx
    mov     QWORD PTR [rsp+32], rdi
    mov     QWORD PTR [rsp+40], rsi
    call    runtime.morestack_noctxt.abi0
    mov     rax, QWORD PTR [rsp+8]
    mov     rbx, QWORD PTR [rsp+16]
    mov     rcx, QWORD PTR [rsp+24]
    mov     rdi, QWORD PTR [rsp+32]
    mov     rsi, QWORD PTR [rsp+40]
    jmp     .L1
