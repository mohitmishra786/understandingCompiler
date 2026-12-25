# Go 1.26.12, x86-64
# go build go/search.go
find:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    mov     rcx, rbx
    xor     edx, edx
.L1:
    cmp     rbx, rdx
    jle     .L4
    lea     rsi, [rdx+rbx]
    shr     rsi, 1
    cmp     rcx, rsi
    jbe     .L5
    mov     r8d, DWORD PTR [rax+rsi*4]
    cmp     edi, r8d
    je      .L3
    jle     .L2
    lea     rdx, [rsi+1]
    jmp     .L1
.L2:
    mov     rbx, rsi
    jmp     .L1
.L3:
    mov     rax, rsi
    pop     rbp
    ret
.L4:
    mov     rax, -1
    pop     rbp
    ret
.L5:
    call    runtime.panicBounds
