# Go 1.26.12, x86-64
# go build go/grid.go
cellRows:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    cmp     rdi, rbx
    jae     .L2
    lea     rcx, [rdi+rdi*2]
    mov     rdx, QWORD PTR [rax+rcx*8+8]
    mov     rcx, QWORD PTR [rax+rcx*8]
    nop     DWORD PTR [rax+rax+0]
    cmp     rsi, rdx
    jae     .L1
    mov     eax, DWORD PTR [rcx+rsi*4]
    pop     rbp
    ret
.L1:
    call    runtime.panicBounds
.L2:
    call    runtime.panicBounds
