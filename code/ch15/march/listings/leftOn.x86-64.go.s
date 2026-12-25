# Go 1.26.12, x86-64
# go build go/left_on.go
leftOn:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L4
    push    rbp
    mov     rbp, rsp
    sub     rsp, 8
    not     rbx
    and     rax, rbx
    movzx   ecx, BYTE PTR [rip+runtime.x86HasPOPCNT]
    test    ecx, ecx
    je      .L2
    xor     ecx, ecx
    popcnt  rcx, rax
    jmp     .L3
.L2:
    call    math/bits.OnesCount64
    mov     rcx, rax
.L3:
    mov     rax, rcx
    add     rsp, 8
    pop     rbp
    ret
.L4:
    mov     QWORD PTR [rsp+8], rax
    mov     QWORD PTR [rsp+16], rbx
    call    runtime.morestack_noctxt.abi0
    mov     rax, QWORD PTR [rsp+8]
    mov     rbx, QWORD PTR [rsp+16]
    jmp     .L1
