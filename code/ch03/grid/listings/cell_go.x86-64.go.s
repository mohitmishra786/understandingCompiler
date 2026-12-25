# Go 1.26.12, x86-64
# go build go/grid.go
cell:
    push    rbp
    mov     rbp, rsp
    test    BYTE PTR [rax], al
    cmp     rbx, 8
    jae     .L2
    lea     rdx, [rbx+rbx*4]
    lea     rdx, [rax+rdx*8]
    cmp     rcx, 10
    jae     .L1
    mov     eax, DWORD PTR [rdx+rcx*4]
    pop     rbp
    ret
.L1:
    nop
    call    runtime.panicBounds
.L2:
    call    runtime.panicBounds
