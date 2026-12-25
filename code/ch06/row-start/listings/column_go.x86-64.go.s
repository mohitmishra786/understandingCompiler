# Go 1.26.12, x86-64
# go build go/column.go
columnSum:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    lea     r10, [rax+rcx*4]
    movsxd  r10, DWORD PTR [r10]
    add     rdx, r10
    lea     rcx, [r9+1]
    nop     DWORD PTR [rax]
.L2:
    cmp     rdi, rcx
    jle     .L3
    mov     r9, rcx
    imul    rcx, rsi
    add     rcx, r8
    cmp     rbx, rcx
    ja      .L1
    jmp     .L4
.L3:
    mov     rax, rdx
    pop     rbp
    ret
.L4:
    nop     DWORD PTR [rax+rax+0]
    call    runtime.panicBounds
