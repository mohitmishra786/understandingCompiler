# Go 1.26.12, x86-64
# go build go/matches.go
matches:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    mov     QWORD PTR [rsp+40], rdi
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    mov     r9d, DWORD PTR [rdi+rcx*4]
    inc     rcx
    cmp     r9d, r8d
    sete    r8b
    movzx   r8d, r8b
    add     rdx, r8
.L2:
    cmp     rbx, rcx
    jle     .L3
    mov     r8d, DWORD PTR [rax+rcx*4]
    cmp     rsi, rcx
    ja      .L1
    jmp     .L4
.L3:
    mov     rax, rdx
    pop     rbp
    ret
.L4:
    xchg    ax, ax
    call    runtime.panicBounds
