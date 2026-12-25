# Go 1.26.12, x86-64
# go build go/guard.go
priceGuarded:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L3
    push    rbp
    mov     rbp, rsp
    sub     rsp, 16
    mov     QWORD PTR [rsp+32], rax
    mov     QWORD PTR [rsp+40], rbx
    lea     rdx, [rip+go:itab.main.plain, main.tariff]
    nop
    cmp     rax, rdx
    jne     .L2
    mov     rdx, rcx
    sar     rcx, 63
    shr     rcx, 62
    add     rcx, rdx
    sar     rcx, 2
    lea     rax, [rcx+rdx]
    add     rsp, 16
    pop     rbp
    ret
.L2:
    mov     rdx, QWORD PTR [rax+24]
    mov     rax, rbx
    mov     rbx, rcx
    call    rdx
    add     rsp, 16
    pop     rbp
    ret
.L3:
    mov     QWORD PTR [rsp+8], rax
    mov     QWORD PTR [rsp+16], rbx
    mov     QWORD PTR [rsp+24], rcx
    call    runtime.morestack_noctxt.abi0
    mov     rax, QWORD PTR [rsp+8]
    mov     rbx, QWORD PTR [rsp+16]
    mov     rcx, QWORD PTR [rsp+24]
    jmp     .L1
