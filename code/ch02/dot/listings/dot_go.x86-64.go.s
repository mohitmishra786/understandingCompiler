# Go 1.26.12, x86-64
# go build go/dot.go
dot:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    mov     QWORD PTR [rsp+40], rdi
    xor     ecx, ecx
    xorps   xmm0, xmm0
    jmp     .L2
.L1:
    mulss   xmm1, DWORD PTR [rdi+rcx*4]
    addss   xmm0, xmm1
    inc     rcx
.L2:
    cmp     rbx, rcx
    jle     .L3
    movss   xmm1, DWORD PTR [rax+rcx*4]
    cmp     rsi, rcx
    ja      .L1
    jmp     .L4
.L3:
    pop     rbp
    ret
.L4:
    call    runtime.panicBounds
