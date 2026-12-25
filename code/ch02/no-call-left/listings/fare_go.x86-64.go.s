# Go 1.26.12, x86-64
# go build go/fare.go
fare:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L2
    push    rbp
    mov     rbp, rsp
    sub     rsp, 8
    lea     eax, [rax+rax*4]
    shl     eax, 4
    lea     ecx, [rax+120]
    sar     ecx, 31
    shr     ecx, 29
    lea     ecx, [rax+rcx]
    lea     ecx, [rcx+120]
    sar     ecx, 3
    sub     eax, ecx
    add     eax, 120
    call    main.logFare
    add     rsp, 8
    pop     rbp
    ret
.L2:
    mov     DWORD PTR [rsp+8], eax
    call    runtime.morestack_noctxt.abi0
    mov     eax, DWORD PTR [rsp+8]
    jmp     .L1
