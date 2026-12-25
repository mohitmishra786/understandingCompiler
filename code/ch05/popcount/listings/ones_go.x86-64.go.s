# Go 1.26.12, x86-64
# go build go/popcount.go
ones:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L4
    push    rbp
    mov     rbp, rsp
    sub     rsp, 8
    movzx   ecx, BYTE PTR [rip+runtime.x86HasPOPCNT]
    test    ecx, ecx
    je      .L2
    xor     ecx, ecx
    popcnt  ecx, eax
    nop
    jmp     .L3
.L2:
    call    math/bits.OnesCount32
    mov     rcx, rax
.L3:
    mov     rax, rcx
    add     rsp, 8
    pop     rbp
    ret
.L4:
    mov     DWORD PTR [rsp+8], eax
    call    runtime.morestack_noctxt.abi0
    mov     eax, DWORD PTR [rsp+8]
    jmp     .L1
