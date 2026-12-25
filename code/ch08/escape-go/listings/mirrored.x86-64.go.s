# Go 1.26.12, x86-64
# go build go/points.go
mirrored:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L2
    push    rbp
    mov     rbp, rsp
    sub     rsp, 16
    mov     QWORD PTR [rsp+32], rax
    mov     QWORD PTR [rsp+40], rbx
    lea     rax, [rip+type:*]
    nop
    call    runtime.newobject
    mov     rcx, QWORD PTR [rsp+32]
    neg     rcx
    mov     QWORD PTR [rax], rcx
    mov     rcx, QWORD PTR [rsp+40]
    neg     rcx
    mov     QWORD PTR [rax+8], rcx
    add     rsp, 16
    pop     rbp
    ret
.L2:
    mov     QWORD PTR [rsp+8], rax
    mov     QWORD PTR [rsp+16], rbx
    call    runtime.morestack_noctxt.abi0
    mov     rax, QWORD PTR [rsp+8]
    mov     rbx, QWORD PTR [rsp+16]
    jmp     .L1
