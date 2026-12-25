# Go 1.26.12, x86-64
# go build go/tree.go
ages:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L3
    push    rbp
    mov     rbp, rsp
    sub     rsp, 16
    test    rax, rax
    je      .L2
    mov     QWORD PTR [rsp+32], rax
    mov     rax, QWORD PTR [rax]
    nop     DWORD PTR [rax+rax+0]
    call    .L1
    mov     QWORD PTR [rsp+8], rax
    mov     rcx, QWORD PTR [rsp+32]
    mov     rax, QWORD PTR [rcx+8]
    call    .L1
    mov     rcx, QWORD PTR [rsp+8]
    mov     rdx, QWORD PTR [rsp+32]
    add     rcx, QWORD PTR [rdx+16]
    add     rax, rcx
    add     rsp, 16
    pop     rbp
    ret
.L2:
    xor     eax, eax
    add     rsp, 16
    pop     rbp
    ret
.L3:
    mov     QWORD PTR [rsp+8], rax
    nop     DWORD PTR [rax+0]
    call    runtime.morestack_noctxt.abi0
    mov     rax, QWORD PTR [rsp+8]
    jmp     .L1
