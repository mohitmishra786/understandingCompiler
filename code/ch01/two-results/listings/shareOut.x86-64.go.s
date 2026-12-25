# Go 1.26.12, x86-64
# go build go/share.go
shareOut:
    push    rbp
    mov     rbp, rsp
    test    rbx, rbx
    je      .L3
    cmp     rbx, -1
    jne     .L1
    neg     rax
    xor     edx, edx
    jmp     .L2
.L1:
    cqo
    idiv    rbx
.L2:
    mov     rbx, rdx
    pop     rbp
    nop
    ret
.L3:
    call    runtime.panicdivide
